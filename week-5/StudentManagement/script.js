// Öğrenci Yönetim Sistemi JavaScript

// Global değişkenler
let students = [];
let currentEditId = null;
let deleteStudentId = null;

// Sayfa yüklendiğinde çalışacak fonksiyon
document.addEventListener('DOMContentLoaded', function() {
    loadStudentsFromStorage();
    initializeEventListeners();
    setDefaultDate();
    displayStudents();
});

// Event listener'ları başlat
function initializeEventListeners() {
    // Form submit event
    document.getElementById('studentForm').addEventListener('submit', handleFormSubmit);
    
    // Arama inputu
    document.getElementById('searchInput').addEventListener('keyup', debounce(filterStudents, 300));
    
    // Filter değişiklikleri
    document.getElementById('departmentFilter').addEventListener('change', filterStudents);
    document.getElementById('statusFilter').addEventListener('change', filterStudents);
    
    // Modal events
    document.getElementById('confirmDelete').addEventListener('click', confirmDelete);
}

// Varsayılan tarihi bugün olarak ayarla
function setDefaultDate() {
    const today = new Date().toISOString().split('T')[0];
    document.getElementById('enrollmentDate').value = today;
}

// LocalStorage'dan öğrencileri yükle
function loadStudentsFromStorage() {
    const storedStudents = localStorage.getItem('students');
    if (storedStudents) {
        students = JSON.parse(storedStudents);
    } else {
        // Örnek veriler ekle
        students = [
            {
                id: 1,
                studentNumber: "2021001",
                firstName: "Ahmet",
                lastName: "Yılmaz",
                email: "ahmet.yilmaz@email.com",
                phone: "0532 123 45 67",
                department: "Bilgisayar Mühendisliği",
                enrollmentDate: "2021-09-15",
                isActive: true
            },
            {
                id: 2,
                studentNumber: "2021002",
                firstName: "Ayşe",
                lastName: "Kaya",
                email: "ayse.kaya@email.com",
                phone: "0533 234 56 78",
                department: "Endüstri Mühendisliği",
                enrollmentDate: "2021-09-15",
                isActive: true
            },
            {
                id: 3,
                studentNumber: "2020001",
                firstName: "Mehmet",
                lastName: "Demir",
                email: "mehmet.demir@email.com",
                phone: "0534 345 67 89",
                department: "İşletme",
                enrollmentDate: "2020-09-15",
                isActive: false
            },
            {
                id: 4,
                studentNumber: "2022001",
                firstName: "Fatma",
                lastName: "Şahin",
                email: "fatma.sahin@email.com",
                phone: "",
                department: "Hukuk",
                enrollmentDate: "2022-09-15",
                isActive: true
            }
        ];
        saveStudentsToStorage();
    }
}

// LocalStorage'a öğrencileri kaydet
function saveStudentsToStorage() {
    localStorage.setItem('students', JSON.stringify(students));
}

// Form submit işlemi
function handleFormSubmit(e) {
    e.preventDefault();
    
    if (validateForm()) {
        const formData = getFormData();
        
        if (currentEditId) {
            updateStudent(currentEditId, formData);
        } else {
            addStudent(formData);
        }
        
        clearForm();
        displayStudents();
    }
}

// Form verilerini al
function getFormData() {
    return {
        id: currentEditId || Date.now(),
        studentNumber: document.getElementById('studentNumber').value.trim(),
        firstName: document.getElementById('firstName').value.trim(),
        lastName: document.getElementById('lastName').value.trim(),
        email: document.getElementById('email').value.trim(),
        phone: document.getElementById('phone').value.trim(),
        department: document.getElementById('department').value,
        enrollmentDate: document.getElementById('enrollmentDate').value,
        isActive: document.getElementById('isActive').checked
    };
}

// Form validasyonu
function validateForm() {
    let isValid = true;
    const form = document.getElementById('studentForm');
    
    // Required field validasyonu
    const requiredFields = ['studentNumber', 'firstName', 'lastName', 'email'];
    
    requiredFields.forEach(fieldId => {
        const field = document.getElementById(fieldId);
        const value = field.value.trim();
        
        clearFieldError(field);
        
        if (!value) {
            showFieldError(field, `${field.labels[0].textContent} zorunludur`);
            isValid = false;
        }
    });
    
    // Email validasyonu
    const emailField = document.getElementById('email');
    if (emailField.value && !isValidEmail(emailField.value)) {
        showFieldError(emailField, 'Geçerli bir email adresi giriniz');
        isValid = false;
    }
    
    // Öğrenci numarası benzersizlik kontrolü
    const studentNumberField = document.getElementById('studentNumber');
    const studentNumber = studentNumberField.value.trim();
    if (studentNumber && isStudentNumberExists(studentNumber, currentEditId)) {
        showFieldError(studentNumberField, 'Bu öğrenci numarası zaten kullanılıyor');
        isValid = false;
    }
    
    // Email benzersizlik kontrolü
    if (emailField.value && isEmailExists(emailField.value, currentEditId)) {
        showFieldError(emailField, 'Bu email adresi zaten kullanılıyor');
        isValid = false;
    }
    
    return isValid;
}

// Email format kontrolü
function isValidEmail(email) {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return emailRegex.test(email);
}

// Öğrenci numarası benzersizlik kontrolü
function isStudentNumberExists(studentNumber, excludeId = null) {
    return students.some(student => 
        student.studentNumber === studentNumber && student.id !== excludeId
    );
}

// Email benzersizlik kontrolü
function isEmailExists(email, excludeId = null) {
    return students.some(student => 
        student.email === email && student.id !== excludeId
    );
}

// Field hata göster
function showFieldError(field, message) {
    field.classList.add('is-invalid');
    const feedback = field.nextElementSibling;
    if (feedback && feedback.classList.contains('invalid-feedback')) {
        feedback.textContent = message;
    }
}

// Field hata temizle
function clearFieldError(field) {
    field.classList.remove('is-invalid', 'is-valid');
    const feedback = field.nextElementSibling;
    if (feedback && feedback.classList.contains('invalid-feedback')) {
        feedback.textContent = '';
    }
}

// Yeni öğrenci ekle - CREATE işlemi
function addStudent(studentData) {
    students.push(studentData);
    saveStudentsToStorage();
    showToast('Öğrenci başarıyla eklendi!', 'success');
}

// Öğrenci güncelle - UPDATE işlemi
function updateStudent(id, studentData) {
    const index = students.findIndex(student => student.id === id);
    if (index !== -1) {
        students[index] = { ...studentData, id };
        saveStudentsToStorage();
        showToast('Öğrenci başarıyla güncellendi!', 'success');
        currentEditId = null;
    }
}

// Öğrenci sil - DELETE işlemi
function deleteStudent(id) {
    const student = students.find(s => s.id === id);
    if (student) {
        deleteStudentId = id;
        document.getElementById('deleteStudentInfo').textContent = 
            `${student.firstName} ${student.lastName} (${student.studentNumber})`;
        
        const modal = new bootstrap.Modal(document.getElementById('deleteModal'));
        modal.show();
    }
}

// Silme onayı
function confirmDelete() {
    if (deleteStudentId) {
        const index = students.findIndex(student => student.id === deleteStudentId);
        if (index !== -1) {
            students.splice(index, 1);
            saveStudentsToStorage();
            displayStudents();
            showToast('Öğrenci başarıyla silindi!', 'success');
        }
        
        deleteStudentId = null;
        const modal = bootstrap.Modal.getInstance(document.getElementById('deleteModal'));
        modal.hide();
    }
}

// Öğrenci düzenle - READ ve form doldur
function editStudent(id) {
    const student = students.find(s => s.id === id);
    if (student) {
        currentEditId = id;
        
        // Formu doldur
        document.getElementById('studentNumber').value = student.studentNumber;
        document.getElementById('firstName').value = student.firstName;
        document.getElementById('lastName').value = student.lastName;
        document.getElementById('email').value = student.email;
        document.getElementById('phone').value = student.phone;
        document.getElementById('department').value = student.department;
        document.getElementById('enrollmentDate').value = student.enrollmentDate;
        document.getElementById('isActive').checked = student.isActive;
        
        // Form başlığını güncelle
        document.querySelector('.card-header h4').innerHTML = 
            '<i class="fas fa-edit me-2"></i>Öğrenci Düzenle';
        
        // Kaydet butonunu güncelle
        const submitButton = document.querySelector('#studentForm button[type="submit"]');
        submitButton.innerHTML = '<i class="fas fa-save me-1"></i> Güncelle';
        
        // Forma scroll yap
        document.getElementById('studentForm').scrollIntoView({ 
            behavior: 'smooth', 
            block: 'start' 
        });
    }
}

// Formu temizle
function clearForm() {
    document.getElementById('studentForm').reset();
    setDefaultDate();
    currentEditId = null;
    
    // Form başlığını sıfırla
    document.querySelector('.card-header h4').innerHTML = 
        '<i class="fas fa-user-plus me-2"></i>Öğrenci Ekle/Düzenle';
    
    // Kaydet butonunu sıfırla
    const submitButton = document.querySelector('#studentForm button[type="submit"]');
    submitButton.innerHTML = '<i class="fas fa-save me-1"></i> Kaydet';
    
    // Tüm hata mesajlarını temizle
    const inputs = document.querySelectorAll('.form-control, .form-select');
    inputs.forEach(input => clearFieldError(input));
}

// Öğrencileri göster - READ işlemi
function displayStudents(studentsToShow = students) {
    const tbody = document.getElementById('studentTableBody');
    const noDataMessage = document.getElementById('noDataMessage');
    const studentCount = document.getElementById('studentCount');
    
    if (studentsToShow.length === 0) {
        tbody.innerHTML = '';
        noDataMessage.classList.remove('d-none');
        studentCount.textContent = '0 öğrenci';
        return;
    }
    
    noDataMessage.classList.add('d-none');
    studentCount.textContent = `${studentsToShow.length} öğrenci`;
    
    tbody.innerHTML = studentsToShow.map(student => `
        <tr class="fade-in">
            <td><strong>${student.studentNumber}</strong></td>
            <td>${student.firstName} ${student.lastName}</td>
            <td>${student.email}</td>
            <td>${student.phone || '-'}</td>
            <td>${student.department || '-'}</td>
            <td>${formatDate(student.enrollmentDate)}</td>
            <td>
                <span class="badge ${student.isActive ? 'status-active' : 'status-inactive'}">
                    <span class="status-icon ${student.isActive ? 'active' : 'inactive'}"></span>
                    ${student.isActive ? 'Aktif' : 'Pasif'}
                </span>
            </td>
            <td>
                <div class="btn-group btn-group-sm" role="group">
                    <button class="btn btn-warning btn-sm" onclick="editStudent(${student.id})" 
                            title="Düzenle">
                        <i class="fas fa-edit"></i>
                    </button>
                    <button class="btn btn-danger btn-sm" onclick="deleteStudent(${student.id})" 
                            title="Sil">
                        <i class="fas fa-trash"></i>
                    </button>
                    <button class="btn btn-info btn-sm" onclick="toggleStudentStatus(${student.id})" 
                            title="${student.isActive ? 'Pasif Yap' : 'Aktif Yap'}">
                        <i class="fas fa-${student.isActive ? 'pause' : 'play'}"></i>
                    </button>
                </div>
            </td>
        </tr>
    `).join('');
}

// Öğrenci durumunu değiştir
function toggleStudentStatus(id) {
    const index = students.findIndex(student => student.id === id);
    if (index !== -1) {
        students[index].isActive = !students[index].isActive;
        saveStudentsToStorage();
        displayStudents();
        
        const status = students[index].isActive ? 'aktif' : 'pasif';
        showToast(`Öğrenci durumu ${status} olarak güncellendi!`, 'success');
    }
}

// Öğrencileri filtrele ve ara
function filterStudents() {
    const searchTerm = document.getElementById('searchInput').value.toLowerCase().trim();
    const departmentFilter = document.getElementById('departmentFilter').value;
    const statusFilter = document.getElementById('statusFilter').value;
    
    let filteredStudents = students.filter(student => {
        // Arama terimi kontrolü
        const matchesSearch = !searchTerm || 
            student.firstName.toLowerCase().includes(searchTerm) ||
            student.lastName.toLowerCase().includes(searchTerm) ||
            student.studentNumber.toLowerCase().includes(searchTerm) ||
            student.email.toLowerCase().includes(searchTerm);
        
        // Bölüm filtresi
        const matchesDepartment = !departmentFilter || student.department === departmentFilter;
        
        // Durum filtresi
        const matchesStatus = !statusFilter || 
            (statusFilter === 'true' && student.isActive) ||
            (statusFilter === 'false' && !student.isActive);
        
        return matchesSearch && matchesDepartment && matchesStatus;
    });
    
    displayStudents(filteredStudents);
}

// Tarihi formatla
function formatDate(dateString) {
    if (!dateString) return '-';
    const date = new Date(dateString);
    return date.toLocaleDateString('tr-TR');
}

// Toast bildirim göster
function showToast(message, type = 'success') {
    const toastId = type === 'success' ? 'successToast' : 'errorToast';
    const messageId = type === 'success' ? 'successMessage' : 'errorMessage';
    
    document.getElementById(messageId).textContent = message;
    
    const toast = new bootstrap.Toast(document.getElementById(toastId));
    toast.show();
}

// Debounce fonksiyonu (arama için)
function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func(...args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}

// Veri dışa aktar (JSON)
function exportData() {
    const dataStr = JSON.stringify(students, null, 2);
    const dataBlob = new Blob([dataStr], {type: 'application/json'});
    const url = URL.createObjectURL(dataBlob);
    const link = document.createElement('a');
    link.href = url;
    link.download = 'ogrenci_verileri.json';
    link.click();
    URL.revokeObjectURL(url);
    
    showToast('Veriler başarıyla dışa aktarıldı!', 'success');
}

// Verileri içe aktar
function importData(event) {
    const file = event.target.files[0];
    if (file) {
        const reader = new FileReader();
        reader.onload = function(e) {
            try {
                const importedStudents = JSON.parse(e.target.result);
                students = importedStudents;
                saveStudentsToStorage();
                displayStudents();
                showToast('Veriler başarıyla içe aktarıldı!', 'success');
            } catch (error) {
                showToast('Dosya formatı hatalı!', 'error');
            }
        };
        reader.readAsText(file);
    }
}

// Tüm verileri sıfırla
function resetAllData() {
    if (confirm('Tüm öğrenci verilerini silmek istediğinizden emin misiniz? Bu işlem geri alınamaz!')) {
        students = [];
        saveStudentsToStorage();
        displayStudents();
        clearForm();
        showToast('Tüm veriler başarıyla silindi!', 'success');
    }
}

// İstatistikleri göster
function showStatistics() {
    const totalStudents = students.length;
    const activeStudents = students.filter(s => s.isActive).length;
    const inactiveStudents = totalStudents - activeStudents;
    
    const departments = {};
    students.forEach(student => {
        if (student.department) {
            departments[student.department] = (departments[student.department] || 0) + 1;
        }
    });
    
    let statsText = `Toplam Öğrenci: ${totalStudents}\n`;
    statsText += `Aktif: ${activeStudents}\n`;
    statsText += `Pasif: ${inactiveStudents}\n\n`;
    statsText += 'Bölümler:\n';
    
    Object.entries(departments).forEach(([dept, count]) => {
        statsText += `- ${dept}: ${count}\n`;
    });
    
    alert(statsText);
}