SET search_path TO public;
CREATE TABLE IF NOT EXISTS "students" (
    "id" INTEGER NOT NULL,
    "surname" VARCHAR(50) NOT NULL,
    "group" VARCHAR(10) NULL DEFAULT NULL::character varying,
    "active" BOOLEAN NOT NULL DEFAULT true,
    PRIMARY KEY ("id")
);

SET search_path TO learning;
CREATE TABLE IF NOT EXISTS "subjects" (
    "subject_id" INTEGER NOT NULL,
    "name" VARCHAR NOT NULL,
    "active" BOOLEAN NOT NULL DEFAULT true,
    PRIMARY KEY ("subject_id")
);


CREATE TABLE IF NOT EXISTS "marks" (
    "mark_id" INTEGER NOT NULL,
    "mark" INTEGER NOT NULL DEFAULT 1,
    "student" INTEGER NOT NULL,
    "subject" INTEGER NOT NULL,
    PRIMARY KEY ("mark_id"),
    CONSTRAINT "FK_marks_learning.subjects" FOREIGN KEY ("subject") REFERENCES learning.subjects(subject_id) ON UPDATE NO ACTION ON DELETE NO ACTION,
    CONSTRAINT "FK_marks_public.students" FOREIGN KEY ("student") REFERENCES public.students(id) ON UPDATE CASCADE ON DELETE RESTRICT
);

SET search_path TO accounting;
CREATE TABLE IF NOT EXISTS "attendance" (
    "atten_id" INTEGER NOT NULL,
    "datetime" TIMESTAMP NOT NULL DEFAULT now(),
    "student" INTEGER NOT NULL,
    "subject" INTEGER NOT NULL,
    PRIMARY KEY ("atten_id"),
    CONSTRAINT "FK_attendance_learning.subjects" FOREIGN KEY ("subject") REFERENCES learning.subjects(subject_id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    CONSTRAINT "FK_attendance_public.students" FOREIGN KEY ("student") REFERENCES public.students(id) ON UPDATE RESTRICT ON DELETE RESTRICT
);


CREATE TABLE IF NOT EXISTS "reasons" (
    "reason_id" INTEGER NOT NULL,
    "description" VARCHAR(50) NULL DEFAULT NULL,
    "student" INTEGER NOT NULL,
    "subject" INTEGER NOT NULL,
    "datetime" TIMESTAMP NOT NULL DEFAULT now(),
    PRIMARY KEY ("reason_id"),
    CONSTRAINT "FK_reasons_learning.subjects" FOREIGN KEY ("subject") REFERENCES learning.subjects(subject_id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    CONSTRAINT "FK_reasons_public.students" FOREIGN KEY ("student") REFERENCES public.students(id) ON UPDATE RESTRICT ON DELETE RESTRICT
);


INSERT INTO public.students VALUES 
    (2, 'Петров', 'КМ-1', true),
    (3, 'Митрофанов', 'СД-3', true),
    (4, 'Иванов', 'СД-3', true),
    (5, 'Колбасин', 'КМ-2', true),
    (6, 'Дружинин', 'КМ-2', true),
    (7, 'Бобров', 'КМ-2', true);


INSERT INTO learning.subjects VALUES 
    (1, 'Линейная алгебра и аналитическая геометрия', true),
    (2, 'Автоматизированные системы управления технологическими процессами', true),
    (3, 'Исследование операций', true),
    (4, 'Алгоритмы и структуры обработки данных', true),
    (5, 'Философия', true),
    (6, 'Разработка клиент-серверных приложений', true),
    (7, 'Тестирование и верификация ПО', true),
    (8, 'Управление требованиями в ИТ-проектах', true);


INSERT INTO accounting.attendance VALUES 
    (4, '2025-11-17 16:51:22.803936', 4, 7),
    (5, '2025-11-17 16:51:54.908134', 6, 7),
    (6, '2025-11-17 16:52:01.612252', 4, 4);


INSERT INTO accounting.reasons VALUES 
    (1, 'Захотел ', 4, 5, '2025-11-17 16:54:42.867521');


INSERT INTO learning.marks VALUES 
    (1, 5, 6, 3),
    (2, 4, 4, 4),
    (3, 5, 3, 2),
    (6, 3, 2, 5);