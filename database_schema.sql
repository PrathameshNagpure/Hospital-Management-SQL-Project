CREATE TABLE `doctors` (
   `doctor_id` text,
   `first_name` text,
   `last_name` text,
   `specialization` text,
   `phone_number` bigint DEFAULT NULL,
   `years_experience` int DEFAULT NULL,
   `hospital_branch` text,
   `email` text
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci


CREATE TABLE `appointments` (
   `appointment_id` text,
   `patient_id` text,
   `doctor_id` text,
   `appointment_date` text,
   `appointment_time` text,
   `reason_for_visit` text,
   `status` text
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci


CREATE TABLE `treatments` (
   `treatment_id` text,
   `appointment_id` text,
   `treatment_type` text,
   `description` text,
   `cost` double DEFAULT NULL,
   `treatment_date` text
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci


CREATE TABLE `billing` (
   `bill_id` text,
   `patient_id` text,
   `treatment_id` text,
   `bill_date` text,
   `amount` double DEFAULT NULL,
   `payment_method` text,
   `payment_status` text
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci

CREATE TABLE `patients` (
   `patient_id` text,
   `first_name` text,
   `last_name` text,
   `gender` text,
   `date_of_birth` text,
   `contact_number` bigint DEFAULT NULL,
   `address` text,
   `registration_date` text,
   `insurance_provider` text,
   `insurance_number` text,
   `email` text
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci