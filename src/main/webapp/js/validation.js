/**
 * Client-side form validation for Employee Management System
 */

function validateEmployeeForm(formId) {
    const form = document.getElementById(formId);
    if (!form) return false;

    let isValid = true;
    clearErrors(form);

    const fullname = form.querySelector('[name="fullname"]');
    const email = form.querySelector('[name="email"]');
    const phone = form.querySelector('[name="phone"]');
    const position = form.querySelector('[name="position"]');
    const salary = form.querySelector('[name="salary"]');
    const address = form.querySelector('[name="address"]');
    const dateJoined = form.querySelector('[name="date_joined"]');

    if (!fullname || fullname.value.trim().length < 2) {
        showError(fullname, 'Full name is required (minimum 2 characters).');
        isValid = false;
    }

    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!email || !emailPattern.test(email.value.trim())) {
        showError(email, 'Please enter a valid email address.');
        isValid = false;
    }

    const phonePattern = /^[+]?[\d\s\-()]{7,20}$/;
    if (!phone || !phonePattern.test(phone.value.trim())) {
        showError(phone, 'Please enter a valid phone number.');
        isValid = false;
    }

    if (!position || position.value.trim().length < 2) {
        showError(position, 'Position is required.');
        isValid = false;
    }

    const salaryValue = salary ? parseFloat(salary.value) : NaN;
    if (!salary || isNaN(salaryValue) || salaryValue <= 0) {
        showError(salary, 'Salary must be a positive number.');
        isValid = false;
    }

    if (!address || address.value.trim().length < 5) {
        showError(address, 'Address is required (minimum 5 characters).');
        isValid = false;
    }

    if (!dateJoined || !dateJoined.value) {
        showError(dateJoined, 'Date joined is required.');
        isValid = false;
    }

    return isValid;
}

function showError(input, message) {
    if (!input) return;
    input.classList.add('error');
    const group = input.closest('.form-group');
    if (!group) return;
    let errorEl = group.querySelector('.error-text');
    if (!errorEl) {
        errorEl = document.createElement('span');
        errorEl.className = 'error-text';
        group.appendChild(errorEl);
    }
    errorEl.textContent = message;
    errorEl.classList.add('show');
}

function clearErrors(form) {
    form.querySelectorAll('.form-control.error').forEach(el => el.classList.remove('error'));
    form.querySelectorAll('.error-text').forEach(el => {
        el.classList.remove('show');
        el.textContent = '';
    });
}

function resetForm(formId) {
    const form = document.getElementById(formId);
    if (form) {
        form.reset();
        clearErrors(form);
    }
}

function setupFormValidation(formId) {
    const form = document.getElementById(formId);
    if (!form) return;

    form.addEventListener('submit', function (e) {
        if (!validateEmployeeForm(formId)) {
            e.preventDefault();
        }
    });
}

document.addEventListener('DOMContentLoaded', function () {
    setupFormValidation('addEmployeeForm');
    setupFormValidation('editEmployeeForm');
    setupFormValidation('editModalForm');
});
