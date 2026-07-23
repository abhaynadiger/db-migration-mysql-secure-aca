SELECT 'owners' AS table_name, COUNT(*) AS row_count FROM owners
UNION ALL SELECT 'pets', COUNT(*) FROM pets
UNION ALL SELECT 'types', COUNT(*) FROM types
UNION ALL SELECT 'vets', COUNT(*) FROM vets
UNION ALL SELECT 'specialties', COUNT(*) FROM specialties
UNION ALL SELECT 'vet_specialties', COUNT(*) FROM vet_specialties
UNION ALL SELECT 'visits', COUNT(*) FROM visits;