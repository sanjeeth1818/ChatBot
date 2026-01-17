import re
import string
from collections import Counter

class IntentRecognizer:
    def __init__(self):
        # Define intents and their associated keywords
        self.intent_keywords = {
            'greeting': ['hello', 'hi', 'hey', 'greetings', 'good morning', 'good afternoon', 'good evening', 'howdy'],
            'farewell': ['bye', 'goodbye', 'see you', 'later', 'good night', 'farewell', 'take care'],
            'thanks': ['thank', 'thanks', 'appreciate', 'grateful'],
            'help': ['help', 'assist', 'guide', 'explain', 'how do i', 'how to', 'what can you do'],
            'availability': ['available', 'vacancy', 'free', 'book', 'reserve', 'when can i', 'available date'],
            'price': ['price', 'cost', 'rate', 'fee', 'how much', 'pricing', 'charge', 'expensive', 'cheap'],
            'facilities': ['facilities', 'amenities', 'feature', 'have', 'offer', 'service', 'include', 'provide'],
            'location': ['where', 'location', 'area', 'address', 'place', 'direction', 'city', 'nearby'],
            'rating': ['rating', 'review', 'star', 'feedback', 'opinion', 'comment', 'good', 'bad'],
            'user_info': ['my name', 'who am i', 'remember me', 'know me', 'personal'],
            'name_providing': ['my name is', 'i am', 'call me', 'name\'s'],
            'booking': ['book', 'reserve', 'make reservation', 'booking', 'schedule', 'confirm']
        }
        
        # Define entity types
        self.entity_patterns = {
            'hotel': [
                r'\b([a-z]+\s*)+(hotel|resort|lodge|inn)\b', 
                r'\b(hotel|resort|lodge|inn)\b'
            ],
            'date': [
                r'\b(today|tomorrow|next week|weekend|this weekend|next weekend)\b',
                r'\b(monday|tuesday|wednesday|thursday|friday|saturday|sunday)\b',
                r'\b(this|next)\s+(monday|tuesday|wednesday|thursday|friday|saturday|sunday)\b',
                r'\bin\s+(\d+)\s+days?\b',
                r'\b\d{1,2}(st|nd|rd|th)?\s+(of\s+)?(january|february|march|april|may|june|july|august|september|october|november|december)\b'
            ],
            'number': [r'\b\d+\b'],
            'person_name': [r'\bmy name is\s+([a-z]+\s*)+\b', r'\bi am\s+([a-z]+\s*)+\b']
        }

    def preprocess_text(self, text):
        """Clean and normalize input text"""
        # Convert to lowercase
        text = text.lower()
        
        # Store original text with punctuation for entity extraction
        text_with_punct = text
        
        # Remove punctuation
        text = text.translate(str.maketrans('', '', string.punctuation))
        
        # Remove extra whitespace
        text = ' '.join(text.split())
        
        return text, text_with_punct
    
    def extract_entities(self, text):
        """Extract entities from text"""
        entities = {}
        
        # Convert to lowercase for matching
        text_lower = text.lower()
        
        # Extract hotel names using regex patterns
        for pattern in self.entity_patterns['hotel']:
            matches = re.findall(pattern, text_lower, re.IGNORECASE)
            if matches:
                if isinstance(matches[0], tuple):
                    entities['hotel'] = ' '.join(matches[0]).strip()
                else:
                    # Handle single match
                    match = matches[0]
                    # Check if it's a complete hotel name or just a type
                    hotel_types = ['hotel', 'resort', 'lodge', 'inn']
                    if match in hotel_types:
                        # If it's just a type, look for words before it
                        for hotel_type in hotel_types:
                            if hotel_type in text_lower:
                                parts = text_lower.split(hotel_type)
                                if parts[0].strip():
                                    words = parts[0].strip().split()
                                    # Get the last 1-2 words before the hotel type
                                    if len(words) > 1:
                                        potential_name = f"{words[-2]} {words[-1]} {hotel_type}"
                                        entities['hotel'] = potential_name.strip()
                                    else:
                                        potential_name = f"{words[-1]} {hotel_type}"
                                        entities['hotel'] = potential_name.strip()
                                break
                    else:
                        entities['hotel'] = match
                break
        
        # Special case for specific hotel names like "Seaside Resort" that might not match patterns
        hotel_keywords = ['seaside', 'resort', 'abc', 'city', 'lodge']
        for keyword in hotel_keywords:
            if keyword in text_lower and 'hotel' not in entities:
                # Find the keyword and get surrounding context
                words = text_lower.split()
                for i, word in enumerate(words):
                    if keyword in word:
                        # Look ahead for hotel terms
                        if i < len(words) - 1 and words[i+1] in ['hotel', 'resort', 'lodge', 'inn']:
                            entities['hotel'] = f"{word} {words[i+1]}"
                            break
                        # Look behind for hotel terms
                        elif i > 0 and words[i-1] in ['hotel', 'resort', 'lodge', 'inn']:
                            entities['hotel'] = f"{words[i-1]} {word}"
                            break
                        else:
                            # Extract using surrounding words
                            start = max(0, i-1)
                            end = min(len(words), i+2)
                            potential_name = ' '.join(words[start:end])
                            entities['hotel'] = potential_name
                            break
        
        # Extract dates - prioritize checking for explicit words first
        date_keywords = {
            'today': 'today', 
            'tomorrow': 'tomorrow', 
            'next week': 'next week',
            'weekend': 'weekend',
            'this weekend': 'this weekend',
            'next weekend': 'next weekend'
        }
        
        # First, check for direct date mentions
        for date_word, date_value in date_keywords.items():
            if date_word in text_lower:
                entities['date'] = date_value
                break
        
        # If no direct date found, check patterns
        if 'date' not in entities:
            for pattern in self.entity_patterns['date']:
                matches = re.findall(pattern, text_lower, re.IGNORECASE)
                if matches:
                    if isinstance(matches[0], tuple):
                        entities['date'] = ' '.join(matches[0]).strip()
                    else:
                        entities['date'] = matches[0]
                    break
        
        # Extract person name
        for pattern in self.entity_patterns['person_name']:
            matches = re.findall(pattern, text_lower, re.IGNORECASE)
            if matches:
                if 'my name is' in text_lower:
                    name_parts = text_lower.split('my name is')
                    if len(name_parts) > 1:
                        entities['person_name'] = name_parts[1].strip()
                elif 'i am' in text_lower:
                    name_parts = text_lower.split('i am')
                    if len(name_parts) > 1:
                        entities['person_name'] = name_parts[1].strip()
        
        return entities
    
    def get_intent(self, text):
        """Determine the intent of the text"""
        processed_text, text_with_punct = self.preprocess_text(text)
        entities = self.extract_entities(text)
        
        # Calculate intent scores
        intent_scores = Counter()
        
        for intent, keywords in self.intent_keywords.items():
            for keyword in keywords:
                if keyword in processed_text:
                    # Increase score by 1 for each keyword match
                    intent_scores[intent] += 1
                    
                    # Bonus points for multi-word phrases
                    if ' ' in keyword and keyword in processed_text:
                        intent_scores[intent] += 2
        
        # Special case for name providing
        if 'my name is' in processed_text or 'i am' in processed_text:
            intent_scores['name_providing'] += 5
        
        # Special case for asking their name
        if 'what is my name' in processed_text or 'do you know my name' in processed_text:
            intent_scores['user_info'] += 5
        
        # Special boost for availability if a hotel and date are mentioned together
        if 'hotel' in entities and 'date' in entities and intent_scores['availability'] > 0:
            intent_scores['availability'] += 3
        
        # Special boost for price if a hotel is mentioned
        if 'hotel' in entities and intent_scores['price'] > 0:
            intent_scores['price'] += 2
        
        # Specific boost for availability questions
        if 'available' in processed_text and 'hotel' in entities:
            intent_scores['availability'] += 4
            
        # Extra boost for future dates with availability questions
        future_date_terms = ['tomorrow', 'next week', 'weekend', 'monday', 'tuesday', 'wednesday', 'thursday', 'friday']
        if 'date' in entities and any(term in entities['date'] for term in future_date_terms):
            if intent_scores['availability'] > 0:
                intent_scores['availability'] += 2
        
        # Get the highest scoring intent
        if intent_scores:
            top_intent = intent_scores.most_common(1)[0][0]
        else:
            top_intent = 'unknown'
        
        return {
            'intent': top_intent,
            'entities': entities,
            'confidence': intent_scores[top_intent] / 10 if intent_scores else 0.1  # Normalize confidence
        }

# Usage example
if __name__ == "__main__":
    recognizer = IntentRecognizer()
    
    # Test with some sample queries
    test_queries = [
        "Hello, how are you?",
        "Is ABC Hotel available tomorrow?",
        "How much does Seaside Resort cost per night?",
        "What facilities does City Lodge have?",
        "Where is ABC Hotel located?",
        "My name is John",
        "What is my name?",
        "Thank you for your help",
        "Goodbye",
        "Is Seaside Resort available today?",
        "Is Seaside Resort available tomorrow?",
        "Is Seaside Resort available next weekend?"
    ]
    
    for query in test_queries:
        result = recognizer.get_intent(query)
        print(f"Query: {query}")
        print(f"Intent: {result['intent']}")
        print(f"Entities: {result['entities']}")
        print(f"Confidence: {result['confidence']:.2f}")
        print("-" * 50) 