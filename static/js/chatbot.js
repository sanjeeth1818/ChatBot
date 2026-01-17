document.addEventListener('DOMContentLoaded', function() {
    // Chatbot elements
    const chatbotToggle = document.getElementById('chatbot-toggle');
    const chatbotContainer = document.getElementById('chatbot-container');
    const chatbotClose = document.getElementById('chatbot-close');
    const chatbotMessages = document.getElementById('chatbot-messages');
    const userInput = document.getElementById('user-input');
    const sendBtn = document.getElementById('send-btn');

    // Toggle chatbot visibility
    chatbotToggle.addEventListener('click', function() {
        chatbotContainer.classList.add('active');
        chatbotContainer.style.display = 'block';
        
        // Auto-focus on the input field
        setTimeout(() => {
            userInput.focus();
        }, 300);
    });

    // Close chatbot
    chatbotClose.addEventListener('click', function() {
        chatbotContainer.classList.remove('active');
        setTimeout(() => {
            chatbotContainer.style.display = 'none';
        }, 300);
    });

    // Handle user message submission
    function handleUserMessage() {
        const messageText = userInput.value.trim();
        
        if (messageText === '') {
            return;
        }

        // Add user message to the chat
        addMessage(messageText, 'user');
        
        // Clear the input field
        userInput.value = '';
        
        // Send the message to the server and get a response
        sendMessageToServer(messageText);
    }

    // Send button click event
    sendBtn.addEventListener('click', handleUserMessage);

    // Enter key press event
    userInput.addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            handleUserMessage();
        }
    });

    // Add a message to the chat
    function addMessage(text, sender) {
        const messageElement = document.createElement('div');
        messageElement.classList.add('message');
        messageElement.classList.add(sender === 'user' ? 'user-message' : 'bot-message');
        
        const messageContent = document.createElement('div');
        messageContent.classList.add('message-content');
        messageContent.textContent = text;
        
        messageElement.appendChild(messageContent);
        chatbotMessages.appendChild(messageElement);
        
        // Scroll to the bottom of the chat
        chatbotMessages.scrollTop = chatbotMessages.scrollHeight;
    }

    // Add a typing indicator to show the bot is "typing"
    function addTypingIndicator() {
        const typingElement = document.createElement('div');
        typingElement.classList.add('message', 'bot-message', 'typing-indicator');
        
        const typingContent = document.createElement('div');
        typingContent.classList.add('message-content');
        typingContent.innerHTML = '<span>.</span><span>.</span><span>.</span>';
        
        typingElement.appendChild(typingContent);
        chatbotMessages.appendChild(typingElement);
        
        // Scroll to the bottom of the chat
        chatbotMessages.scrollTop = chatbotMessages.scrollHeight;
        
        return typingElement;
    }

    // Remove the typing indicator
    function removeTypingIndicator(indicator) {
        chatbotMessages.removeChild(indicator);
    }

    // Send the message to the server and handle the response
    function sendMessageToServer(message) {
        // Add typing indicator
        const typingIndicator = addTypingIndicator();
        
        // Send the message to the server
        fetch('/api/chat', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({ message: message })
        })
        .then(response => response.json())
        .then(data => {
            // Remove typing indicator
            removeTypingIndicator(typingIndicator);
            
            // Add the bot's response to the chat
            addMessage(data.response, 'bot');
        })
        .catch(error => {
            // Remove typing indicator
            removeTypingIndicator(typingIndicator);
            
            // Show error message
            addMessage('Sorry, there was an error processing your request. Please try again.', 'bot');
            console.error('Error:', error);
        });
    }
}); 