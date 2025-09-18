const ctx1 = document.getElementById('CALL_Details').getContext('2d');

// Initialize the chart with empty data
const chart = new Chart(ctx1, {
    type: 'polarArea',
    data: {
        labels: [],  // Start with empty labels
        datasets: [{
            label: 'Calls',
            data: [],  // Start with empty data
            backgroundColor: '#FF4081',
            borderColor: '#FF4081',
            fill: false
        }]
    },
    options: {
        scales: {
            x: {
                type: 'linear',  // Use a linear scale for the x-axis
                min: 0,
                max: 24,
                ticks: {
                    stepSize: 1,  // Show labels for every hour
                    callback: function(value, index) {
                        return value;  // Display the raw value as the label
                    }
                },
                title: {
                    display: true,
                    text: 'Hours'
                }
            },
            y: {
                beginAtZero: true,
                title: {
                    display: true,
                    text: 'Number of Calls'
                },
                min: 0,
                max: 20  // Adjust max based on your data range
            }
        }
    }
});

// Function to fetch and update chart data
function updateChart() {
	
    fetch('http://192.168.5.57:8080/app/rest/api/v2/hoursbysix')
        .then(response => response.json())
        .then(data => {
            const chartData = data.map(item => item.Count);
            const labels = data.map(item => item.Hour);

            // Update chart labels and data
            chart.data.labels = labels;
            chart.data.datasets[0].data = chartData;

            // Update the chart to reflect new data
            chart.update();
        })
        .catch(error => console.error('Error fetching data:', error));
}

// Call the update function initially
updateChart();

// Set interval to update the chart every 5 seconds (5000 milliseconds)
setInterval(updateChart, 3000);



const ctx2 = document.getElementById('CALL_Details').getContext('2d');

// Initialize the chart with empty data
const chart1 = new Chart(ctx2, {
    type: 'line',
    data: {
        labels: [],  // Start with empty labels
        datasets: [{
            label: 'Calls',
            data: [],  // Start with empty data
            backgroundColor: '#FF4081',
            borderColor: '#FF4081',
            fill: false
        }]
    },
    options: {
        scales: {
            x: {
                type: 'linear',  // Use a linear scale for the x-axis
                min: 0,
                max: 24,
                ticks: {
                    stepSize: 1,  // Show labels for every hour
                    callback: function(value, index) {
                        return value;  // Display the raw value as the label
                    }
                },
                title: {
                    display: true,
                    text: 'Hours'
                }
            },
            y: {
                beginAtZero: true,
                title: {
                    display: true,
                    text: 'Number of Calls'
                },
                min: 0,
                max: 20  // Adjust max based on your data range
            }
        }
    }
});

// Function to fetch and update chart data
function updateChart() {
	
    fetch('http://192.168.5.57:8080/app/rest/api/v2/hoursbysix')
        .then(response => response.json())
        .then(data => {
            const chartData = data.map(item => item.Count);
            const labels = data.map(item => item.Hour);

            // Update chart labels and data
            chart.data.labels = labels;
            chart.data.datasets[0].data = chartData;

            // Update the chart to reflect new data
            chart.update();
        })
        .catch(error => console.error('Error fetching data:', error));
}

// Call the update function initially
updateChart();

// Set interval to update the chart every 5 seconds (5000 milliseconds)
setInterval(updateChart, 3000);


const ctx3 = document.getElementById('CALL_Details').getContext('2d');

// Initialize the chart with empty data
const chart2 = new Chart(ctx3, {
    type: 'scatter',
    data: {
        labels: [],  // Start with empty labels
        datasets: [{
            label: 'Calls',
            data: [],  // Start with empty data
            backgroundColor: '#FF4081',
            borderColor: '#FF4081',
            fill: false
        }]
    },
    options: {
        scales: {
            x: {
                type: 'linear',  // Use a linear scale for the x-axis
                min: 0,
                max: 24,
                ticks: {
                    stepSize: 1,  // Show labels for every hour
                    callback: function(value, index) {
                        return value;  // Display the raw value as the label
                    }
                },
                title: {
                    display: true,
                    text: 'Hours'
                }
            },
            y: {
                beginAtZero: true,
                title: {
                    display: true,
                    text: 'Number of Calls'
                },
                min: 0,
                max: 20  // Adjust max based on your data range
            }
        }
    }
});

// Function to fetch and update chart data
function updateChart() {
	
    fetch('http://192.168.5.57:8080/app/rest/api/v2/hoursbysix')
        .then(response => response.json())
        .then(data => {
            const chartData = data.map(item => item.Count);
            const labels = data.map(item => item.Hour);

            // Update chart labels and data
            chart.data.labels = labels;
            chart.data.datasets[0].data = chartData;

            // Update the chart to reflect new data
            chart.update();
        })
        .catch(error => console.error('Error fetching data:', error));
}

// Call the update function initially
updateChart();

// Set interval to update the chart every 5 seconds (5000 milliseconds)
setInterval(updateChart, 3000);

const ctx4 = document.getElementById('CALL_Details').getContext('2d');

// Initialize the chart with empty data
const chart3 = new Chart(ctx4, {
    type: 'bar',
    data: {
        labels: [],  // Start with empty labels
        datasets: [{
            label: 'Calls',
            data: [],  // Start with empty data
            backgroundColor: '#FF4081',
            borderColor: '#FF4081',
            fill: false
        }]
    },
    options: {
        scales: {
            x: {
                type: 'linear',  // Use a linear scale for the x-axis
                min: 0,
                max: 24,
                ticks: {
                    stepSize: 1,  // Show labels for every hour
                    callback: function(value, index) {
                        return value;  // Display the raw value as the label
                    }
                },
                title: {
                    display: true,
                    text: 'Hours'
                }
            },
            y: {
                beginAtZero: true,
                title: {
                    display: true,
                    text: 'Number of Calls'
                },
                min: 0,
                max: 20  // Adjust max based on your data range
            }
        }
    }
});

// Function to fetch and update chart data
function updateChart() {
	
    fetch('http://192.168.5.57:8080/app/rest/api/v2/hoursbysix')
        .then(response => response.json())
        .then(data => {
            const chartData = data.map(item => item.Count);
            const labels = data.map(item => item.Hour);

            // Update chart labels and data
            chart.data.labels = labels;
            chart.data.datasets[0].data = chartData;

            // Update the chart to reflect new data
            chart.update();
        })
        .catch(error => console.error('Error fetching data:', error));
}

// Call the update function initially
updateChart();

// Set interval to update the chart every 5 seconds (5000 milliseconds)
setInterval(updateChart, 3000);







