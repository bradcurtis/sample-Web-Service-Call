
// script.js


async function callWebService() {
    const url = 'http://jsonplaceholder.typicode.com/posts'; // Replace with your web service URL
    const options = {
       
        method: 'GET', // Or 'POST', 'PUT', 'DELETE', etc.
        headers: {
            'Content-Type': 'application/json',
            // Add any other headers required by your web service, e.g., Authorization
        },
        // For POST/PUT requests, include a body:
        // body: JSON.stringify({ key: 'value' })
    };

    try {
        const response = await fetch(url, options);
        if (!response.ok) {
            throw new Error(`HTTP error! status: ${response.status}`);
        }
        const data = await response.json(); // Or response.text() if the response is not JSON
        console.log('Web service response:', data);
    } catch (error) {
        console.error('Error calling web service:', error);
    }
}

callWebService();