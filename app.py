from flask import Flask, render_template, request, jsonify, session
from flask_cors import CORS
import mysql.connector
import json
import os
from datetime import date, datetime, timedelta
import uuid
from nlp_intent import IntentRecognizer
import random
import re

app = Flask(__name__)
app.secret_key = os.urandom(24)
CORS(app)

# Initialize the NLP intent recognizer
intent_recognizer = IntentRecognizer()

# Database configuration - Update with your database credentials
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': '',
    'database': 'airbnb_chatbot'
}

# Add response templates for dynamic answers
PRICE_TEMPLATES = [
    "The price for {hotel} is ${price} per night.",
    "{hotel} costs ${price} per night.",
    "You can book {hotel} for ${price} a night.",
    "A night at {hotel} is ${price}."
]

AVAILABILITY_TEMPLATES = [
    "Yes, {hotel} is available {date}!",
    "Good news! {hotel} is free {date}.",
    "{hotel} can be booked {date}.",
    "{hotel} is open for booking {date}."
]

UNAVAILABLE_TEMPLATES = [
    "I'm sorry, {hotel} is not available {date}.",
    "Unfortunately, {hotel} is booked {date}.",
    "{hotel} is not free {date}.",
    "No availability for {hotel} {date}."
]

FACILITIES_TEMPLATES = [
    "The facilities at {hotel} include: {facilities}",
    "{hotel} offers: {facilities}",
    "You can enjoy these amenities at {hotel}: {facilities}",
    "Facilities at {hotel}: {facilities}"
]

def get_db_connection():
    conn = mysql.connector.connect(**DB_CONFIG)
    return conn, conn.cursor(dictionary=True, buffered=True)

@app.route('/')
def index():
    # Generate a unique session ID if not exists
    if 'user_session_id' not in session:
        session['user_session_id'] = str(uuid.uuid4())
    return render_template('index.html')

@app.route('/api/chat', methods=['POST'])
def chat():
    data = request.json
    message = data.get('message', '')
    user_id = session.get('user_session_id', 'anonymous')
    
    # Restore context from session if available
    context = session.get('chat_context', {})
    
    # Get conversation context if exists (from DB, if needed)
    # context = get_conversation_context(user_id)  # Not used for booking flow
    
    # Process the message and get a response
    response, updated_context = process_message(message, context, user_id)
    
    # Save the updated context in the session
    session['chat_context'] = updated_context
    
    # Log the interaction
    log_interaction(user_id, message, response, updated_context)
    
    return jsonify({
        'response': response,
        'context': updated_context
    })

def get_conversation_context(user_id):
    try:
        conn, cursor = get_db_connection()
        
        # Get the most recent interaction for this user
        query = """
        SELECT context_data FROM Interaction_Log 
        WHERE user_id = %s 
        ORDER BY interaction_date DESC 
        LIMIT 1
        """
        cursor.execute(query, (user_id,))
        result = cursor.fetchone()
        
        cursor.close()
        conn.close()
        
        if result and result['context_data']:
            return json.loads(result['context_data'])
        return {}
    except Exception as e:
        print(f"Error getting context: {e}")
        return {}

def save_conversation_context(user_id, context):
    # This will be handled by log_interaction function
    pass

def log_interaction(user_id, query, response, context):
    try:
        conn, cursor = get_db_connection()
        
        # Check if user exists in Users table
        user_check_query = "SELECT user_id FROM Users WHERE session_id = %s"
        cursor.execute(user_check_query, (user_id,))
        user_result = cursor.fetchone()
        
        db_user_id = None
        if not user_result:
            # Create a new user entry
            user_insert_query = "INSERT INTO Users (session_id) VALUES (%s)"
            cursor.execute(user_insert_query, (user_id,))
            conn.commit()
            db_user_id = cursor.lastrowid
        else:
            db_user_id = user_result['user_id']
        
        # Insert the interaction
        log_query = """
        INSERT INTO Interaction_Log (user_id, query, response, context_data) 
        VALUES (%s, %s, %s, %s)
        """
        cursor.execute(log_query, (db_user_id, query, response, json.dumps(context)))
        
        conn.commit()
        cursor.close()
        conn.close()
        
    except Exception as e:
        print(f"Error logging interaction: {e}")

def process_message(message, context, user_id):
    # Initialize context if it doesn't exist
    if not context:
        context = {}

    # 1. Check for booking info if pending (this must be FIRST)
    if 'booking_pending' in context:
        # Even more flexible extraction: handle line breaks and various punctuation
        msg_flat = message.replace('\n', ' ')
        print(f"[DEBUG] Booking msg_flat: {msg_flat}")
        booking_match = re.search(
            r"my name is\s*([a-zA-Z ]+)[,;:\s]*([\d]+)\s*guests?[,;:\s]*nic[:\s]*([a-zA-Z0-9]+)",
            msg_flat, re.IGNORECASE
        )
        print(f"[DEBUG] Booking regex match: {booking_match}")
        if booking_match:
            user_name = booking_match.group(1).strip()
            guests = int(booking_match.group(2))
            nic = booking_match.group(3).strip()
            booking = context['booking_pending']
            # Store booking in DB
            try:
                conn, cursor = get_db_connection()
                cursor.execute(
                    "INSERT INTO Bookings (user_name, nic, guests, listing_id, booking_date) VALUES (%s, %s, %s, %s, %s)",
                    (user_name, nic, guests, booking['listing_id'], booking['date'])
                )
                conn.commit()
                # Mark the hotel as unavailable for that date
                cursor.execute(
                    "UPDATE Availability SET is_available = FALSE WHERE listing_id = %s AND available_date = %s",
                    (booking['listing_id'], booking['date'])
                )
                conn.commit()
                cursor.close()
                conn.close()
            except Exception as e:
                print(f"Error saving booking: {e}")
                return "Sorry, there was a problem saving your booking. Please try again.", context
            context.pop('booking_pending')
            return (
                f"Thank you, {user_name}! Your booking for {guests} guest(s) at {booking['hotel']} on {booking['date']} is confirmed. Your NIC: {nic}.",
                context
            )
        else:
            return "Please provide your name, number of guests, and NIC in the format: 'My name is John, 2 guests, NIC 123456789V'", context

    # Use NLP to detect intent and entities
    nlp_result = intent_recognizer.get_intent(message)
    intent = nlp_result['intent']
    entities = nlp_result['entities']
    confidence = nlp_result['confidence']
    
    # Log the detected intent and entities (for debugging)
    print(f"Detected intent: {intent} (confidence: {confidence:.2f})")
    print(f"Detected entities: {entities}")
    
    # Add intent and entities to context
    context['last_intent'] = intent
    context['entities'] = entities  # Store the complete entities dict
    if entities:
        for entity_type, entity_value in entities.items():
            context[f"last_{entity_type}"] = entity_value
    # Store the last user message for fallback extraction
    context['last_user_message'] = message
    
    # Process based on intent
    if intent == 'greeting':
        return get_dynamic_response('Greeting', context), context
    
    if intent == 'farewell':
        return get_dynamic_response('Farewell', context), context
    
    if intent == 'thanks':
        return get_dynamic_response('Thanks', context), context
    
    if intent == 'user_info':
        return handle_name_query(user_id, context)
    
    if intent == 'name_providing' and 'person_name' in entities:
        return handle_name_provided_entity(entities['person_name'], user_id, context)
    elif intent == 'name_providing':
        return handle_name_provided(message, user_id, context)
    
    if intent == 'availability':
        # Check if we have a hotel entity
        if 'hotel' in entities:
            hotel_name = entities['hotel']
            return handle_availability_query_entity(hotel_name, context)
        else:
            # Use the old method as fallback
            return handle_availability_query(message, context)
    
    # Handle hotel price queries with context
    if intent == 'price':
        if 'hotel' in entities:
            return handle_price_query(entities['hotel'], context)
        elif "last_queried_listing" in context:
            return handle_price_query(context["last_queried_listing"], context)
        else:
            return "Which hotel are you interested in the price for?", context
    
    # Handle facilities query with context
    if intent == 'facilities':
        if 'hotel' in entities:
            return handle_facilities_query(entities['hotel'], context)
        elif "last_queried_listing" in context:
            return handle_facilities_query(context["last_queried_listing"], context)
        else:
            return "Which hotel's facilities would you like to know about?", context
    
    # Location queries
    if intent == 'location':
        if 'hotel' in entities:
            return handle_location_query(entities['hotel'], context)
        elif "last_queried_listing" in context:
            return handle_location_query(context["last_queried_listing"], context)
        else:
            return "Which hotel's location would you like to know about?", context
    
    # Rating queries
    if intent == 'rating':
        if 'hotel' in entities:
            return handle_rating_query(entities['hotel'], context)
        elif "last_queried_listing" in context:
            return handle_rating_query(context["last_queried_listing"], context)
        else:
            return "Which hotel's ratings would you like to know about?", context
            
    # Default response if low confidence or unknown intent
    if confidence < 0.3:
        # Fallback: Check Learned_Answers table for a similar question
        try:
            conn, cursor = get_db_connection()
            cursor.execute("SELECT answer FROM Learned_Answers WHERE question = %s", (message.strip(),))
            learned = cursor.fetchone()
            cursor.close()
            conn.close()
            if learned:
                return learned['answer'], context
        except Exception as e:
            print(f"Error checking Learned_Answers: {e}")
        # If user is responding to a learning prompt
        if context.get('learning_pending'):
            # Save the user's answer to the last unknown question
            last_question = context.get('last_unknown_question')
            user_id_db = None
            try:
                conn, cursor = get_db_connection()
                # Get user_id from session_id
                cursor.execute("SELECT user_id FROM Users WHERE session_id = %s", (user_id,))
                user_row = cursor.fetchone()
                if user_row:
                    user_id_db = user_row['user_id']
                cursor.execute(
                    "INSERT INTO Learned_Answers (question, answer, user_id) VALUES (%s, %s, %s)",
                    (last_question, message.strip(), user_id_db)
                )
                conn.commit()
                cursor.close()
                conn.close()
            except Exception as e:
                print(f"Error saving learned answer: {e}")
                return "Sorry, I couldn't save your answer. Please try again.", context
            context.pop('learning_pending', None)
            context.pop('last_unknown_question', None)
            return "Thank you! I've learned something new.", context
        # If not, prompt the user to teach the bot
        context['learning_pending'] = True
        context['last_unknown_question'] = message.strip()
        return ("I'm not sure how to help with that. Would you like to teach me the answer? "
                "If yes, please reply with the correct answer."), context
    # Default response
    return "I'm not sure how to help with that. You can ask about hotel availability, prices, or facilities.", context

def get_dynamic_response(intent, context=None):
    try:
        conn, cursor = get_db_connection()
        query = "SELECT response_text FROM Dynamic_Responses WHERE intent = %s"
        cursor.execute(query, (intent,))
        results = cursor.fetchall()
        cursor.close()
        conn.close()
        if results:
            responses = [row['response_text'] for row in results]
            last_response = None
            if context and f'last_{intent}_response' in context:
                last_response = context[f'last_{intent}_response']
                possible = [r for r in responses if r != last_response]
                if possible:
                    chosen = random.choice(possible)
                else:
                    chosen = random.choice(responses)
            else:
                chosen = random.choice(responses)
            if context is not None:
                context[f'last_{intent}_response'] = chosen
            return chosen
        return "I'm not sure how to respond to that."
    except Exception as e:
        print(f"Error getting dynamic response: {e}")
        return "I'm having trouble retrieving a response right now."

def handle_name_query(user_id, context):
    try:
        conn, cursor = get_db_connection()
        
        query = "SELECT user_name FROM Users WHERE session_id = %s"
        cursor.execute(query, (user_id,))
        result = cursor.fetchone()
        
        cursor.close()
        conn.close()
        
        if result and result['user_name']:
            return f"Your name is {result['user_name']}!", context
        else:
            return "I don't know your name yet. You can tell me by saying 'My name is...'", context
    except Exception as e:
        print(f"Error handling name query: {e}")
        return "I'm having trouble retrieving your name right now.", context

def handle_name_provided(message, user_id, context):
    try:
        # Extract name from message
        if "my name is" in message.lower():
            name = message.lower().split("my name is")[1].strip()
        elif "i am" in message.lower():
            name = message.lower().split("i am")[1].strip()
        else:
            return "I didn't catch your name. Can you say 'My name is...'?", context
        
        # Capitalize first letter of each word in name
        name = ' '.join(word.capitalize() for word in name.split())
        
        conn, cursor = get_db_connection()
        
        # Update user's name in database
        query = "UPDATE Users SET user_name = %s WHERE session_id = %s"
        cursor.execute(query, (name, user_id))
        conn.commit()
        
        cursor.close()
        conn.close()
        
        # Update context
        context["user_name"] = name
        
        return f"Nice to meet you, {name}! How can I help you today?", context
    except Exception as e:
        print(f"Error handling name provided: {e}")
        return "I'm having trouble saving your name right now.", context

def handle_name_provided_entity(name, user_id, context):
    try:
        # Capitalize first letter of each word in name
        name = ' '.join(word.capitalize() for word in name.split())
        
        conn, cursor = get_db_connection()
        
        # Update user's name in database
        query = "UPDATE Users SET user_name = %s WHERE session_id = %s"
        cursor.execute(query, (name, user_id))
        conn.commit()
        
        cursor.close()
        conn.close()
        
        # Update context
        context["user_name"] = name
        
        return f"Nice to meet you, {name}! How can I help you today?", context
    except Exception as e:
        print(f"Error handling name provided: {e}")
        return "I'm having trouble saving your name right now.", context

def handle_availability_query(message, context):
    try:
        # Extract hotel name from message - this is a simple approach
        # In a real application, you'd use NLP for better entity extraction
        message_parts = message.lower().split()
        
        # Try to identify a hotel name in the message
        hotel_name = None
        for i, word in enumerate(message_parts):
            if word in ["hotel", "place"]:
                if i > 0:
                    hotel_name = message_parts[i-1]
                    if i > 1:
                        hotel_name = message_parts[i-2] + " " + hotel_name
                    break
        
        if not hotel_name:
            return "Which hotel's availability would you like to check?", context
        
        conn, cursor = get_db_connection()
        
        # Search for listings with similar names
        query = """
        SELECT l.listing_id, l.listing_name, a.is_available, a.available_date 
        FROM Listings l
        LEFT JOIN Availability a ON l.listing_id = a.listing_id 
        WHERE l.listing_name LIKE %s AND a.available_date = %s
        """
        cursor.execute(query, (f"%{hotel_name}%", date.today()))
        result = cursor.fetchone()
        
        cursor.close()
        conn.close()
        
        if result:
            # Update context with the queried listing
            context["last_queried_listing"] = result['listing_name']
            context["last_query_type"] = "availability"
            
            if result['is_available']:
                return f"Yes, {result['listing_name']} is available today!", context
            else:
                return f"I'm sorry, {result['listing_name']} is not available today.", context
        else:
            return f"I couldn't find information about a hotel called '{hotel_name}'.", context
            
    except Exception as e:
        print(f"Error handling availability query: {e}")
        return "I'm having trouble checking availability right now.", context

def get_all_hotel_names():
    try:
        conn, cursor = get_db_connection()
        query = "SELECT listing_id, listing_name FROM Listings"
        cursor.execute(query)
        results = cursor.fetchall()
        cursor.close()
        conn.close()
        
        return {result['listing_id']: result['listing_name'] for result in results}
    except Exception as e:
        print(f"Error getting hotel names: {e}")
        return {}

def find_best_matching_hotel(input_name, hotels_dict):
    if not input_name or not hotels_dict:
        return None, 0
    
    input_name = input_name.lower().strip()
    best_match = None
    highest_score = 0
    
    for hotel_id, hotel_name in hotels_dict.items():
        hotel_lower = hotel_name.lower()
        
        # Exact match gets highest score
        if hotel_lower == input_name:
            return hotel_name, 1.0
        
        # Check if input is contained in hotel name or vice versa
        if input_name in hotel_lower:
            score = len(input_name) / len(hotel_lower)
            if score > highest_score:
                highest_score = score
                best_match = hotel_name
        elif hotel_lower in input_name:
            score = len(hotel_lower) / len(input_name)
            if score > highest_score:
                highest_score = score
                best_match = hotel_name
                
        # Check for word-by-word match (e.g., "seaside" in "Seaside Resort")
        input_words = input_name.split()
        hotel_words = hotel_lower.split()
        
        for word in input_words:
            if word in hotel_words:
                score = 0.5  # Partial match
                if score > highest_score:
                    highest_score = score
                    best_match = hotel_name
    
    return best_match, highest_score

def handle_availability_query_entity(hotel_name, context):
    try:
        # Get all hotel names from the database
        hotels_dict = get_all_hotel_names()
        
        # Find the best matching hotel name
        best_match, match_score = find_best_matching_hotel(hotel_name, hotels_dict)
        
        # Parse date from context
        query_date = date.today()  # Default to today
        
        # Check if a specific date was mentioned
        if 'date' in context.get('entities', {}):
            date_entity = context['entities'].get('date', '').lower()
            if 'tomorrow' in date_entity:
                query_date = date.today() + timedelta(days=1)
            elif 'next week' in date_entity:
                query_date = date.today() + timedelta(days=7)
            elif 'weekend' in date_entity:
                # Calculate days until next Saturday
                days_until_weekend = (5 - date.today().weekday()) % 7
                if days_until_weekend == 0:  # If today is Saturday
                    query_date = date.today()
                else:
                    query_date = date.today() + timedelta(days=days_until_weekend)
            
            # Add specific date handling for days of the week and month/day dates as needed
            
        # If we have a good match, use it
        if best_match and match_score >= 0.5:
            conn, cursor = get_db_connection()
            
            # First get the listing_id for the hotel
            get_id_query = "SELECT listing_id FROM Listings WHERE listing_name = %s LIMIT 1"
            cursor.execute(get_id_query, (best_match,))
            id_result = cursor.fetchone()
            
            if not id_result:
                cursor.close()
                conn.close()
                return f"I couldn't find any hotel named '{best_match}' in our database.", context
            
            listing_id = id_result['listing_id']
            
            # Check if we need to insert availability data for future dates
            check_future_dates_query = """
            SELECT COUNT(*) as count FROM Availability 
            WHERE listing_id = %s AND available_date = %s
            """
            cursor.execute(check_future_dates_query, (listing_id, query_date))
            result = cursor.fetchone()
            
            if result and result['count'] == 0:
                # No availability data exists for this date, let's create it
                # For this demo, we'll randomly set availability
                is_available = random.choice([True, False])
                
                # Insert new availability record
                insert_query = """
                INSERT INTO Availability (listing_id, available_date, guests_allowed, is_available)
                VALUES (%s, %s, %s, %s)
                """
                cursor.execute(insert_query, (listing_id, query_date, 2, is_available))
                conn.commit()
            
            # Query availability for the specific date
            query = """
            SELECT l.listing_id, l.listing_name, a.is_available, a.available_date 
            FROM Listings l
            JOIN Availability a ON l.listing_id = a.listing_id 
            WHERE l.listing_id = %s AND a.available_date = %s
            """
            cursor.execute(query, (listing_id, query_date))
            result = cursor.fetchone()
            
            cursor.close()
            conn.close()
            
            if result:
                # Update context with the queried listing
                context["last_queried_listing"] = result['listing_name']
                context["last_query_type"] = "availability"
                context["last_query_date"] = query_date.strftime("%Y-%m-%d")
                
                date_str = "today"
                if query_date > date.today():
                    if query_date == date.today() + timedelta(days=1):
                        date_str = "tomorrow"
                    else:
                        date_str = query_date.strftime("%A, %B %d")
                
                if result['is_available']:
                    response = random.choice(AVAILABILITY_TEMPLATES).format(hotel=result['listing_name'], date=date_str)
                    context['booking_pending'] = {
                        'hotel': result['listing_name'],
                        'listing_id': result['listing_id'],
                        'date': query_date.strftime('%Y-%m-%d')
                    }
                    print(f"[DEBUG] Booking available: {result}")
                    return (
                        f"{response} Would you like to book it? Please provide your name, number of guests, and NIC (e.g., 'My name is John, 2 guests, NIC 123456789V').",
                        context
                    )
                else:
                    response = random.choice(UNAVAILABLE_TEMPLATES).format(hotel=result['listing_name'], date=date_str)
                    print(f"[DEBUG] Booking unavailable: {result}")
                    return response, context
            else:
                return f"I found '{best_match}' but I couldn't get its availability information for the requested date.", context
        
        # If no good match, try the direct database query as a fallback
        conn, cursor = get_db_connection()
        
        # First try to find the listing_id
        find_listing_query = """
        SELECT listing_id, listing_name 
        FROM Listings 
        WHERE LOWER(listing_name) LIKE %s
        LIMIT 1
        """
        cursor.execute(find_listing_query, (f"%{hotel_name.lower()}%",))
        listing_result = cursor.fetchone()
        
        if not listing_result:
            cursor.close()
            conn.close()
            return f"I couldn't find information about a hotel called '{hotel_name}'.", context
        
        listing_id = listing_result['listing_id']
        hotel_name = listing_result['listing_name']
        
        # Try with LIKE query
        query = """
        SELECT l.listing_id, l.listing_name, a.is_available, a.available_date 
        FROM Listings l
        JOIN Availability a ON l.listing_id = a.listing_id 
        WHERE l.listing_id = %s AND a.available_date = %s
        """
        cursor.execute(query, (listing_id, query_date))
        result = cursor.fetchone()
        
        # If no availability record, create one
        if not result:
            is_available = random.choice([True, False])
            
            # Insert new availability record
            insert_query = """
            INSERT INTO Availability (listing_id, available_date, guests_allowed, is_available)
            VALUES (%s, %s, %s, %s)
            """
            cursor.execute(insert_query, (listing_id, query_date, 2, is_available))
            conn.commit()
            
            # Query again
            cursor.execute(query, (listing_id, query_date))
            result = cursor.fetchone()
        
        cursor.close()
        conn.close()
        
        if result:
            # Update context with the queried listing
            context["last_queried_listing"] = hotel_name
            context["last_query_type"] = "availability"
            
            date_str = "today"
            if query_date > date.today():
                if query_date == date.today() + timedelta(days=1):
                    date_str = "tomorrow"
                else:
                    date_str = query_date.strftime("%A, %B %d")
            
            if result['is_available']:
                response = random.choice(AVAILABILITY_TEMPLATES).format(hotel=hotel_name, date=date_str)
                context['booking_pending'] = {
                    'hotel': hotel_name,
                    'listing_id': listing_id,
                    'date': query_date.strftime('%Y-%m-%d')
                }
                return (
                    f"{response} Would you like to book it? Please provide your name, number of guests, and NIC (e.g., 'My name is John, 2 guests, NIC 123456789V').",
                    context
                )
            else:
                response = random.choice(UNAVAILABLE_TEMPLATES).format(hotel=hotel_name, date=date_str)
                return response, context
        else:
            return f"I couldn't find availability information about '{hotel_name}' for the requested date.", context
            
    except Exception as e:
        print(f"[ERROR] Exception in handle_availability_query_entity: {e}")
        import traceback
        traceback.print_exc()
        return "I'm having trouble checking availability right now.", context

def handle_price_query(hotel_name, context):
    try:
        # Get all hotel names from the database
        hotels_dict = get_all_hotel_names()
        
        # Find the best matching hotel name
        best_match, match_score = find_best_matching_hotel(hotel_name, hotels_dict)
        
        # If we have a good match, use it
        if best_match and match_score >= 0.5:
            hotel_name = best_match
        
        conn, cursor = get_db_connection()
        
        query = """
        SELECT listing_name, price_per_night 
        FROM Listings 
        WHERE listing_name LIKE %s
        """
        cursor.execute(query, (f"%{hotel_name}%",))
        result = cursor.fetchone()
        
        cursor.close()
        conn.close()
        
        if result:
            context["last_queried_listing"] = result['listing_name']
            context["last_query_type"] = "price"
            # Use a random template
            response = random.choice(PRICE_TEMPLATES).format(hotel=result['listing_name'], price=result['price_per_night'])
            return response, context
        else:
            return f"I couldn't find pricing information for {hotel_name}.", context
            
    except Exception as e:
        print(f"Error handling price query: {e}")
        return "I'm having trouble retrieving price information right now.", context

def handle_facilities_query(hotel_name, context):
    try:
        conn, cursor = get_db_connection()
        
        # In a real implementation, this would join with a Facilities table
        query = """
        SELECT listing_name, description 
        FROM Listings 
        WHERE listing_name LIKE %s
        """
        cursor.execute(query, (f"%{hotel_name}%",))
        result = cursor.fetchone()
        
        cursor.close()
        conn.close()
        
        if result:
            context["last_query_type"] = "facilities"
            # In a real app, you'd fetch actual facilities
            facilities = "WiFi, parking, air conditioning, and a swimming pool. " + result['description']
            response = random.choice(FACILITIES_TEMPLATES).format(hotel=result['listing_name'], facilities=facilities)
            return response, context
        else:
            return f"I couldn't find facility information for {hotel_name}.", context
            
    except Exception as e:
        print(f"Error handling facilities query: {e}")
        return "I'm having trouble retrieving facility information right now.", context

def handle_location_query(hotel_name, context):
    import re
    try:
        # Improved fallback: Trigger if hotel_name is empty, 'hotel', 'is hotel', contains 'is hotel', or doesn't match 'hotel <number>'
        suspicious = False
        hn = hotel_name.strip().lower() if hotel_name else ''
        if (
            not hotel_name
            or hn in ["is hotel", "hotel", ""]
            or "is hotel" in hn
            or re.match(r"^is\s+hotel$", hn)
            or not re.search(r"hotel\s*\d+", hotel_name or "", re.IGNORECASE)
        ):
            suspicious = True
        if suspicious:
            last_message = context.get('last_user_message', '')
            match = re.search(r'(hotel\s*\d+)', last_message, re.IGNORECASE)
            if match:
                hotel_name = match.group(1)
        print(f"[DEBUG] handle_location_query: hotel_name='{hotel_name}'")
        conn, cursor = get_db_connection()
        query = """
        SELECT listing_name, location 
        FROM Listings 
        WHERE listing_name LIKE %s
        """
        cursor.execute(query, (f"%{hotel_name}%",))
        result = cursor.fetchone()
        cursor.close()
        conn.close()
        if result:
            context["last_queried_listing"] = result['listing_name']
            context["last_query_type"] = "location"
            return f"{result['listing_name']} is located in {result['location']}.", context
        else:
            return f"I couldn't find location information for {hotel_name}.", context
    except Exception as e:
        print(f"Error handling location query: {e}")
        return "I'm having trouble retrieving location information right now.", context

def handle_rating_query(hotel_name, context):
    try:
        conn, cursor = get_db_connection()
        
        query = """
        SELECT listing_name, rating, review_count 
        FROM Listings 
        WHERE listing_name LIKE %s
        """
        cursor.execute(query, (f"%{hotel_name}%",))
        result = cursor.fetchone()
        
        cursor.close()
        conn.close()
        
        if result:
            context["last_queried_listing"] = result['listing_name']
            context["last_query_type"] = "rating"
            return f"{result['listing_name']} has a rating of {result['rating']} stars based on {result['review_count']} reviews.", context
        else:
            return f"I couldn't find rating information for {hotel_name}.", context
            
    except Exception as e:
        print(f"Error handling rating query: {e}")
        return "I'm having trouble retrieving rating information right now.", context

if __name__ == '__main__':
    app.run(debug=True) 