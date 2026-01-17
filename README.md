# Airbnb Assistant Chatbot

A Flask-based web application with a chatbot that assists users with their Airbnb-related queries. The chatbot can remember context across multiple interactions, provide dynamic answers from the database, and personalize responses.

## Features

- 🤖 Interactive chatbot for Airbnb assistance
- 💬 Multi-turn conversation memory (remembers context)
- 🏨 Dynamic answers from the database
- 👤 User personalization (remembers user's name)
- 📱 Responsive design for all device sizes

## Technical Stack

- **Backend**: Python (Flask)
- **Database**: MySQL
- **Frontend**: HTML, CSS, JavaScript
- **Dependencies**: See requirements.txt

## Setup Instructions

### Prerequisites

- Python 3.7+
- MySQL Server
- pip (Python package manager)

### Installation Steps

1. **Clone the repository**

2. **Create a virtual environment** (optional but recommended)
   ```
   python -m venv venv
   ```

3. **Activate the virtual environment**
   - Windows:
     ```
     venv\Scripts\activate
     ```
   - macOS/Linux:
     ```
     source venv/bin/activate
     ```

4. **Install dependencies**
   ```
   pip install -r requirements.txt
   ```

5. **Configure Database**
   - Create a MySQL database
   - Update the database configuration in `app.py` and `setup_db.py` with your credentials:
     ```python
     DB_CONFIG = {
         'host': 'localhost',
         'user': 'YOUR_USERNAME',
         'password': 'YOUR_PASSWORD',
         'database': 'airbnb_chatbot'
     }
     ```

6. **Set up the database**
   ```
   python setup_db.py
   ```

7. **Run the application**
   ```
   python app.py
   ```

8. **Access the application**
   Open your browser and navigate to http://127.0.0.1:5000/

## Chatbot Capabilities

The chatbot can answer questions such as:

- "Is ABC Hotel available today?"
- "How much does it cost per night?"
- "What facilities does it have?"
- "What is my name?" (personalization)

The chatbot remembers context, so after asking about a specific hotel, you can ask follow-up questions without mentioning the hotel name again.

## Adding More Features

To extend the chatbot's capabilities:

1. Add more intents and handlers in the `process_message()` function in `app.py`
2. Create new helper functions for specific types of queries
3. Add more data to the database tables
4. Enhance the UI/UX by modifying the HTML/CSS

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- FontAwesome for icons
- Unsplash for sample images 