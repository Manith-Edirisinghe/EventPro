function confirmUpdate() {
    return confirm("Are you sure you want to update your information?");
}

// Function to open and close the sidebar
function toggleNav() {
    var sidebar = document.getElementById("mySidebar");
    if (sidebar.style.width === "250px") {
        sidebar.style.width = "0";
    } else {
        sidebar.style.width = "250px";
    }
}
