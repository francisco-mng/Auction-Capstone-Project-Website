<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ChatWidget.ascx.cs" Inherits="WebApplication1.ChatWidget" %>

<!-- Chat Widget Container -->
<div id="chatWidget" class="chat-widget">
    <!-- Chat Button -->
    <div id="chatButton" class="chat-button" onclick="toggleChat()">
        <i class="fas fa-comments"></i>
    </div>

    <!-- Chat Box -->
    <div id="chatBox" class="chat-box">
        <!-- Chat Header -->
        <div class="chat-header">
            <h6 class="mb-0">Auction Help</h6>
            <button type="button" class="btn-close btn-close-white" onclick="toggleChat()"></button>
        </div>

        <!-- Chat Messages -->
        <div id="chatMessages" class="chat-messages">
            <div class="bot-message">
                <div class="message-bubble bot-bubble">
                    <strong>Assistant:</strong> Hi! I'm here to help with auction questions. What can I help you with?
                </div>
            </div>
        </div>

        <!-- Quick Questions - Bigger and more noticeable -->
        <div class="quick-questions">
            <button type="button" class="btn-quick" data-question="How to bid?">How to bid?</button>
            <button type="button" class="btn-quick" data-question="How to sell?">How to sell?</button>
            <button type="button" class="btn-quick" data-question="Seller payment?">Seller payment</button>
            <button type="button" class="btn-quick" data-question="Return policy?">Return policy</button>
            <button type="button" class="btn-quick" data-question="Payment methods?">Payment methods</button>
            <button type="button" class="btn-quick" data-question="Contact info?">Contact info</button>
        </div>

        <!-- Input Area -->
        <div class="chat-input">
            <input type="text" id="txtUserMessage" class="form-control" placeholder="Type your question..." />
            <button type="button" id="btnSend" class="btn-send">Send</button>
        </div>
    </div>
</div>

<style>
    /* Chat Widget Styles */
    .chat-widget {
        position: fixed;
        bottom: 20px;
        right: 20px;
        z-index: 1000;
    }

    /* Chat Button */
    .chat-button {
        width: 60px;
        height: 60px;
        background: linear-gradient(135deg, #1e3c72, #2a5298);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-size: 24px;
        cursor: pointer;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        transition: all 0.3s ease;
    }

    .chat-button:hover {
        transform: scale(1.1);
        box-shadow: 0 6px 20px rgba(0,0,0,0.3);
    }

    /* Chat Box */
    .chat-box {
        position: absolute;
        bottom: 70px;
        right: 0;
        width: 380px;
        height: 520px;
        background: white;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        display: none;
        flex-direction: column;
        overflow: hidden;
    }

    .chat-box.open {
        display: flex;
        animation: slideUp 0.3s ease;
    }

    @keyframes slideUp {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    /* Chat Header */
    .chat-header {
        background: linear-gradient(135deg, #1e3c72, #2a5298);
        color: white;
        padding: 15px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .chat-header h6 {
        font-weight: 600;
    }

    /* Chat Messages */
    .chat-messages {
        flex: 1;
        padding: 15px;
        overflow-y: auto;
        background: #f8f9fa;
    }

    .user-message, .bot-message {
        margin-bottom: 10px;
        display: flex;
    }

    .user-message {
        justify-content: flex-end;
    }

    .bot-message {
        justify-content: flex-start;
    }

    .message-bubble {
        padding: 10px 15px;
        border-radius: 18px;
        max-width: 80%;
        word-wrap: break-word;
    }

    .user-bubble {
        background: #007bff;
        color: white;
        border-bottom-right-radius: 5px;
    }

    .bot-bubble {
        background: white;
        border: 1px solid #dee2e6;
        border-bottom-left-radius: 5px;
    }

    /* Quick Questions - BIGGER and more noticeable */
    .quick-questions {
        padding: 15px;
        border-top: 1px solid #dee2e6;
        background: white;
        display: flex;
        flex-wrap: wrap;
        gap: 8px;
        max-height: 140px;
        overflow-y: auto;
    }

    .btn-quick {
        background: #f8f9fa;
        border: 2px solid #007bff;
        color: #007bff;
        padding: 8px 16px;
        border-radius: 20px;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        min-width: 120px;
        text-align: center;
    }

    .btn-quick:hover {
        background: #007bff;
        color: white;
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0,123,255,0.3);
    }

    /* Chat Input */
    .chat-input {
        padding: 15px;
        border-top: 1px solid #dee2e6;
        background: white;
        display: flex;
        gap: 10px;
    }

    .chat-input .form-control {
        flex: 1;
        border-radius: 20px;
        padding: 10px 15px;
        border: 1px solid #dee2e6;
    }

    .btn-send {
        background: #007bff;
        color: white;
        border: none;
        border-radius: 20px;
        padding: 10px 20px;
        cursor: pointer;
        transition: background 0.2s ease;
        font-weight: 600;
    }

    .btn-send:hover {
        background: #0056b3;
    }

    /* Scrollbar styling */
    .chat-messages::-webkit-scrollbar {
        width: 6px;
    }

    .chat-messages::-webkit-scrollbar-track {
        background: #f1f1f1;
    }

    .chat-messages::-webkit-scrollbar-thumb {
        background: #c1c1c1;
        border-radius: 3px;
    }

    .quick-questions::-webkit-scrollbar {
        width: 4px;
    }

    .quick-questions::-webkit-scrollbar-thumb {
        background: #007bff;
        border-radius: 2px;
    }
</style>

<script type="text/javascript">
    // Simple FAQ responses - not too transparent
    const faqResponses = {
        'How to bid?': `To place a bid:
1. Browse auction items
2. Click on an item
3. Enter your bid amount
4. Click Place Bid

You need to be registered and logged in to bid.`,

        'How to sell?': `To sell items:
1. Download seller form
2. Complete the form
3. Bring items to our premises
4. We handle the rest!

We work on a commission basis.`,

        'Seller payment?': `Sellers receive payment within 7 working days after auction conclusion via EFT.

Commission fees are deducted from the final sale price.`,

        'Return policy?': `Items can be viewed Saturdays 08:00-14:00.

All goods sold "voetstoots". Items sold as working can be tested upon collection within 5 working days.

No returns once goods leave our premises.`,

        'Payment methods?': `We accept:
• EFT transfers
• Credit/Debit cards
• Cash on collection

Payment due within 48 hours.`,

        'Contact info?': `Contact us:
📞 (027) 69 996 7036
📧 Christiaan.78789@gmail.com
🏠 5 Tisdall Street, Secunda 2302`
    };

    // Toggle chat box visibility
    function toggleChat() {
        var chatBox = document.getElementById('chatBox');
        chatBox.classList.toggle('open');
    }

    // Add message to chat
    function addMessageToChat(message, isUser) {
        var chatMessages = document.getElementById('chatMessages');
        var messageDiv = document.createElement('div');
        messageDiv.className = isUser ? 'user-message' : 'bot-message';
        
        var bubbleClass = isUser ? 'user-bubble' : 'bot-bubble';
        var sender = isUser ? 'You' : 'Assistant';
        
        var formattedMessage = message.replace(/\n/g, '<br>');
        
        messageDiv.innerHTML = `
            <div class="message-bubble ${bubbleClass}">
                <strong>${sender}:</strong> ${formattedMessage}
            </div>
        `;
        
        chatMessages.appendChild(messageDiv);
        chatMessages.scrollTop = chatMessages.scrollHeight;
    }

    // Get bot response
    function getBotResponse(userMessage) {
        // Exact match
        if (faqResponses[userMessage]) {
            return faqResponses[userMessage];
        }
        
        // Simple keyword matching
        const message = userMessage.toLowerCase();
        if (message.includes('bid')) return faqResponses['How to bid?'];
        else if (message.includes('sell')) return faqResponses['How to sell?'];
        else if (message.includes('payment') || message.includes('pay')) return faqResponses['Payment methods?'];
        else if (message.includes('contact') || message.includes('email') || message.includes('phone')) return faqResponses['Contact info?'];
        else if (message.includes('return') || message.includes('refund')) return faqResponses['Return policy?'];
        else if (message.includes('seller') && message.includes('payment')) return faqResponses['Seller payment?'];
        else return "I can help with bidding, selling, payments, returns, and contact information. Try asking one of the quick questions!";
    }

    // Initialize chat functionality
    document.addEventListener('DOMContentLoaded', function () {
        // Quick question buttons
        var quickButtons = document.querySelectorAll('.btn-quick');
        quickButtons.forEach(function (button) {
            button.addEventListener('click', function () {
                var question = this.getAttribute('data-question');
                addMessageToChat(question, true);
                
                setTimeout(function() {
                    var response = getBotResponse(question);
                    addMessageToChat(response, false);
                }, 500);
            });
        });

        // Send button click
        var sendButton = document.getElementById('btnSend');
        var userInput = document.getElementById('txtUserMessage');
        
        if (sendButton && userInput) {
            sendButton.addEventListener('click', function () {
                var message = userInput.value.trim();
                
                if (message) {
                    addMessageToChat(message, true);
                    userInput.value = '';
                    
                    setTimeout(function() {
                        var response = getBotResponse(message);
                        addMessageToChat(response, false);
                    }, 1000);
                }
            });

            // Enter key to send message
            userInput.addEventListener('keypress', function (e) {
                if (e.key === 'Enter') {
                    sendButton.click();
                }
            });
        }
    });
</script>