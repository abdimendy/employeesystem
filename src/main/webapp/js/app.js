/**
 * UI interactions: sidebar, modals, delete confirmation
 */

function toggleSidebar() {
    document.querySelector('.sidebar')?.classList.toggle('open');
}

function openEditModal(employee) {
    const modal = document.getElementById('editModal');
    if (!modal || !employee) return;

    document.getElementById('edit_id').value = employee.id;
    document.getElementById('edit_fullname').value = employee.fullname || '';
    document.getElementById('edit_email').value = employee.email || '';
    document.getElementById('edit_phone').value = employee.phone || '';
    const genderEl = document.getElementById('edit_gender');
    if (genderEl) genderEl.value = employee.gender || 'Male';
    const deptEl = document.getElementById('edit_department_id');
    if (deptEl) deptEl.value = employee.department_id || '';
    document.getElementById('edit_position').value = employee.position || '';
    document.getElementById('edit_salary').value = employee.salary || '';
    document.getElementById('edit_address').value = employee.address || '';
    const dateVal = employee.date_joined || '';
    const dateInput = document.getElementById('edit_date_joined');
    if (dateInput) {
        if (/^\d{4}-\d{2}-\d{2}$/.test(dateVal)) {
            dateInput.value = dateVal;
        } else if (dateVal) {
            const parsed = new Date(dateVal);
            if (!isNaN(parsed.getTime())) {
                dateInput.value = parsed.toISOString().slice(0, 10);
            } else {
                dateInput.value = '';
            }
        } else {
            dateInput.value = '';
        }
    }

    modal.classList.add('active');
    document.body.style.overflow = 'hidden';
}

function openEditFromButton(btn) {
    openEditModal({
        id: btn.dataset.id,
        fullname: btn.dataset.fullname,
        email: btn.dataset.email,
        phone: btn.dataset.phone,
        gender: btn.dataset.gender,
        department_id: btn.dataset.departmentId,
        position: btn.dataset.position,
        salary: btn.dataset.salary,
        address: btn.dataset.address,
        date_joined: btn.dataset.dateJoined
    });
}

function closeEditModal() {
    const modal = document.getElementById('editModal');
    if (modal) {
        modal.classList.remove('active');
        document.body.style.overflow = '';
    }
}

function openDeleteModal(id, name) {
    const modal = document.getElementById('deleteModal');
    if (!modal) return;

    document.getElementById('deleteEmployeeId').value = id;
    document.getElementById('deleteEmployeeName').textContent = name || 'this employee';
    modal.classList.add('active');
    document.body.style.overflow = 'hidden';
}

function closeDeleteModal() {
    const modal = document.getElementById('deleteModal');
    if (modal) {
        modal.classList.remove('active');
        document.body.style.overflow = '';
    }
}

document.addEventListener('DOMContentLoaded', function () {
    document.querySelectorAll('.modal-overlay').forEach(overlay => {
        overlay.addEventListener('click', function (e) {
            if (e.target === overlay) {
                overlay.classList.remove('active');
                document.body.style.overflow = '';
            }
        });
    });

    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') {
            document.querySelectorAll('.modal-overlay.active').forEach(m => m.classList.remove('active'));
            document.body.style.overflow = '';
        }
    });

    const flash = document.querySelector('.alert-flash');
    if (flash) {
        setTimeout(() => {
            flash.style.opacity = '0';
            flash.style.transform = 'translateY(-10px)';
            setTimeout(() => flash.remove(), 400);
        }, 4500);
    }
});
