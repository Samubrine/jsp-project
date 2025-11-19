-- Sample data for Majapahit Reservation System
-- PostgreSQL

-- Insert admin users (password: admin123)
INSERT INTO users (username, password, full_name, role) VALUES
('admin', 'admin123', 'System Administrator', 'admin'),
('admin2', 'admin123', 'Fakultas Administrator', 'admin');

-- Insert student users (password: student123)
INSERT INTO users (username, password, full_name, role) VALUES
('student1', 'student123', 'Budi Santoso', 'student'),
('student2', 'student123', 'Ani Wijaya', 'student'),
('student3', 'student123', 'Candra Dewi', 'student'),
('student4', 'student123', 'Deni Pratama', 'student');

-- Insert sample rooms
INSERT INTO rooms (room_name, capacity, status, description) VALUES
('IF-101', 30, 'available', 'Ruang kuliah lantai 1 dengan proyektor dan AC'),
('IF-102', 40, 'available', 'Ruang kuliah lantai 1 dengan whiteboard besar'),
('IF-201', 35, 'available', 'Ruang kuliah lantai 2 dengan fasilitas lengkap'),
('IF-202', 50, 'available', 'Ruang kuliah besar untuk seminar'),
('Lab-Komputasi', 25, 'available', 'Laboratorium komputer dengan 25 workstation'),
('Lab-Jaringan', 20, 'maintenance', 'Laboratorium jaringan komputer'),
('Ruang Rapat', 15, 'available', 'Ruang rapat untuk diskusi kelompok'),
('Auditorium', 100, 'available', 'Auditorium untuk acara besar');

-- Insert sample reservations
INSERT INTO reservations (user_id, room_id, reservation_date, start_time, end_time, purpose, status) VALUES
(3, 1, CURRENT_DATE + INTERVAL '1 day', '08:00', '10:00', 'Kuliah Pemrograman Web', 'approved'),
(4, 2, CURRENT_DATE + INTERVAL '2 days', '10:00', '12:00', 'Presentasi Tugas Akhir', 'approved'),
(5, 3, CURRENT_DATE + INTERVAL '1 day', '13:00', '15:00', 'Workshop React.js', 'pending'),
(6, 4, CURRENT_DATE + INTERVAL '3 days', '08:00', '12:00', 'Seminar Teknologi AI', 'pending'),
(3, 5, CURRENT_DATE + INTERVAL '4 days', '14:00', '16:00', 'Praktikum Basis Data', 'rejected'),
(4, 7, CURRENT_DATE + INTERVAL '2 days', '15:00', '17:00', 'Rapat Organisasi Mahasiswa', 'approved');
