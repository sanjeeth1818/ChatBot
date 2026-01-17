import mysql.connector
from mysql.connector import Error

# Database configuration - Update with your database credentials
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': '',
    'database': 'airbnb_chatbot'
}

# SQL statements to create tables
CREATE_TABLES_SQL = [
    """
    CREATE TABLE IF NOT EXISTS Users (
        user_id INT AUTO_INCREMENT PRIMARY KEY,
        session_id VARCHAR(100) UNIQUE,
        user_name VARCHAR(100),
        email VARCHAR(100),
        phone_number VARCHAR(15),
        registered_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
    """,
    """
    CREATE TABLE IF NOT EXISTS Listings (
        listing_id INT AUTO_INCREMENT PRIMARY KEY,
        listing_name VARCHAR(100) NOT NULL,
        listing_type VARCHAR(100),
        price_per_night DECIMAL(10,2),
        location VARCHAR(255),
        description TEXT,
        thumbnail_url VARCHAR(255),
        rating DECIMAL(2,1),
        review_count INT
    )
    """,
    """
    CREATE TABLE IF NOT EXISTS Availability (
        availability_id INT AUTO_INCREMENT PRIMARY KEY,
        listing_id INT,
        available_date DATE,
        guests_allowed INT,
        is_available BOOLEAN,
        FOREIGN KEY (listing_id) REFERENCES Listings(listing_id)
    )
    """,
    """
    CREATE TABLE IF NOT EXISTS Interaction_Log (
        interaction_id INT AUTO_INCREMENT PRIMARY KEY,
        user_id INT,
        query TEXT,
        response TEXT,
        interaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        context_data JSON,
        FOREIGN KEY (user_id) REFERENCES Users(user_id)
    )
    """,
    """
    CREATE TABLE IF NOT EXISTS Dynamic_Responses (
        response_id INT AUTO_INCREMENT PRIMARY KEY,
        intent VARCHAR(50),
        response_text TEXT
    )
    """,
    """
    CREATE TABLE IF NOT EXISTS Facilities (
        facility_id INT AUTO_INCREMENT PRIMARY KEY,
        facility_name VARCHAR(100)
    )
    """,
    """
    CREATE TABLE IF NOT EXISTS Listing_Facilities (
        listing_id INT,
        facility_id INT,
        FOREIGN KEY (listing_id) REFERENCES Listings(listing_id),
        FOREIGN KEY (facility_id) REFERENCES Facilities(facility_id)
    )
    """,
    """
    CREATE TABLE IF NOT EXISTS Learned_Answers (
        id INT AUTO_INCREMENT PRIMARY KEY,
        question TEXT NOT NULL,
        answer TEXT NOT NULL,
        user_id INT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (user_id) REFERENCES Users(user_id)
    )
    """
]

# Generate 50 sample listings
SAMPLE_LISTINGS = [
    f"('Hotel {i}', 'Hotel', {100 + i * 2}.00, 'City {i}, Country', 'Sample hotel description {i}', {3.0 + (i % 3) * 0.5}, {10 + i})"
    for i in range(1, 51)
]

# Build user values list separately to avoid f-string backslash issues
SAMPLE_USER_VALUES = []
for i in range(1, 51):
    session_id = f"session_{i}"
    user_name = f"User {i}"
    email = f"user{i}@example.com"
    phone = f"123456789{i % 10}"
    SAMPLE_USER_VALUES.append(f"('{session_id}', '{user_name}', '{email}', '{phone}')")

SAMPLE_DATA_SQL = [
    f"""
    INSERT INTO Listings (listing_name, listing_type, price_per_night, location, description, rating, review_count)
    VALUES {', '.join(SAMPLE_LISTINGS)}
    """,
    # Add 50 availabilities for today
    f"""
    INSERT INTO Availability (listing_id, available_date, guests_allowed, is_available)
    VALUES {', '.join(f'({i}, CURDATE(), {1 + (i % 4)}, {str(i % 2 == 0).upper()})' for i in range(1, 51))}
    """,
    # Add 50 users
    f"""
    INSERT INTO Users (session_id, user_name, email, phone_number)
    VALUES {', '.join(SAMPLE_USER_VALUES)}
    """,
    # Add some dynamic responses
    """
    INSERT INTO Dynamic_Responses (intent, response_text)
    VALUES 
        ('Greeting', 'Hello! How can I assist you with your accommodation needs today?'),
        ('Greeting', 'Hi there! What can I do for you?'),
        ('Greeting', 'Hey! Need help with a booking?'),
        ('Thanks', 'You are welcome! Is there anything else I can help you with?'),
        ('Thanks', 'Glad I could help!'),
        ('Farewell', 'Thank you for chatting with Airbnb Assistant. Have a great day!'),
        ('Farewell', 'See you next time!'),
        ('Farewell', 'Goodbye!')
    """,
    # Add facilities
    """
    INSERT INTO Facilities (facility_name) VALUES
        ('WiFi'),
        ('Parking'),
        ('Air Conditioning'),
        ('Swimming Pool'),
        ('Breakfast'),
        ('Gym'),
        ('Pet Friendly'),
        ('Restaurant'),
        ('Bar'),
        ('Laundry Service')
    """,
    # Assign some facilities to the first 10 hotels for demo
    """
    INSERT INTO Listing_Facilities (listing_id, facility_id) VALUES
        (1, 1), (1, 2), (1, 3), (1, 4),
        (2, 1), (2, 2), (2, 5), (2, 6),
        (3, 1), (3, 7), (3, 8),
        (4, 2), (4, 3), (4, 9),
        (5, 1), (5, 4), (5, 10),
        (6, 2), (6, 3), (6, 5),
        (7, 1), (7, 6), (7, 7),
        (8, 3), (8, 8), (8, 9),
        (9, 1), (9, 2), (9, 10),
        (10, 4), (10, 5), (10, 6)
    """
]

CLEAR_DATA_SQL = [
    "SET FOREIGN_KEY_CHECKS = 0;",
    "TRUNCATE TABLE Listing_Facilities;",
    "TRUNCATE TABLE Facilities;",
    "TRUNCATE TABLE Availability;",
    "TRUNCATE TABLE Bookings;",
    "TRUNCATE TABLE Interaction_Log;",
    "TRUNCATE TABLE Dynamic_Responses;",
    "TRUNCATE TABLE Users;",
    "TRUNCATE TABLE Listings;",
    "SET FOREIGN_KEY_CHECKS = 1;"
]

def create_database():
    try:
        # Connect to MySQL server (without database specified)
        conn = mysql.connector.connect(
            host=DB_CONFIG['host'],
            user=DB_CONFIG['user'],
            password=DB_CONFIG['password']
        )
        
        if conn.is_connected():
            cursor = conn.cursor()
            
            # Create database if it doesn't exist
            cursor.execute(f"CREATE DATABASE IF NOT EXISTS {DB_CONFIG['database']}")
            print(f"Database '{DB_CONFIG['database']}' created or already exists.")
            
            cursor.close()
            conn.close()
            
    except Error as e:
        print(f"Error creating database: {e}")

def setup_tables():
    try:
        # Connect to the database
        conn = mysql.connector.connect(**DB_CONFIG)
        
        if conn.is_connected():
            cursor = conn.cursor()
            
            # Create tables
            for create_table_sql in CREATE_TABLES_SQL:
                cursor.execute(create_table_sql)
            
            print("Tables created successfully.")
            
            # Clear all data first
            for clear_sql in CLEAR_DATA_SQL:
                try:
                    cursor.execute(clear_sql)
                    conn.commit()
                except Exception as e:
                    print(f"Warning when clearing data: {e}")
            
            # Insert sample data
            for sample_data_sql in SAMPLE_DATA_SQL:
                try:
                    cursor.execute(sample_data_sql)
                    conn.commit()
                except Error as e:
                    # Continue with next statements if one fails (e.g., due to duplicate entries)
                    print(f"Warning when inserting sample data: {e}")
            
            print("Sample data inserted successfully.")
            
            cursor.close()
            conn.close()
            
    except Error as e:
        print(f"Error setting up tables: {e}")

if __name__ == "__main__":
    create_database()
    setup_tables()
    print("Database setup completed.") 