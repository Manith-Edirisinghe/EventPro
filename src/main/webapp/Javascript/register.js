document.addEventListener("DOMContentLoaded", function () {
    const form = document.getElementById("form");

    form.addEventListener("submit", function (event) {
        const fname = document.getElementById("fname").value.trim();
        const lname = document.getElementById("lname").value.trim();
        const email = document.getElementById("email").value.trim();
        const uname = document.getElementById("uname").value.trim();
        const passwd = document.getElementById("passwd").value.trim();
        const repasswd = document.getElementById("repasswd").value.trim();
        const termsChecked = document.getElementById("register-check").checked;
        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (!/^[a-zA-Z]+$/.test(fname)) {
            alert("First name must contain only letters.");
            event.preventDefault();
            return;
        }

        if (!/^[a-zA-Z]+$/.test(lname)) {
            alert("Last name must contain only letters.");
            event.preventDefault();
            return;
        }

        if (!emailPattern.test(email)) {
            alert("Please enter a valid email address.");
            event.preventDefault();
            return;
        }

        if (uname === "") {
            alert("Username cannot be empty.");
            event.preventDefault();
            return;
        }

        if (passwd.length < 6) {
            alert("Password must be at least 6 characters long.");
            event.preventDefault();
            return;
        }

        if (passwd !== repasswd) {
            alert("Passwords do not match.");
            event.preventDefault();
            return;
        }

        if (!termsChecked) {
            alert("You must agree to the terms and conditions.");
            event.preventDefault();
            return;
        }
    });
});
