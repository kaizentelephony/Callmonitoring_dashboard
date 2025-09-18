/**
 * 
 */
// script.js
function fetchRecords() {
  $.ajax({
    url: "http://192.168.5.57:8080/app/rest/api/v2/callinfo", // Replace with your API endpoint
    method: "GET",
    success: function (data) {
      displayRecords(data.records); // Adjust key based on your API response structure
    },
    error: function (err) {
      console.error("Error fetching data:", err);
    },
  });
}

function displayRecords(records) {
  const container = $('#record-cards');
  container.empty(); // Clear existing content

  records.forEach((record) => {
    const card = `
      <div class="record-card">
        <h3>${record.title}</h3>
        <p>ID: ${record.id}</p>
        <p>Description: ${record.description}</p>
        <p>Date: ${record.date}</p>
      </div>
    `;
    container.append(card);
  });
}

// Call the function to fetch and display records
fetchRecords();
