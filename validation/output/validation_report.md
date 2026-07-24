from jumpbox:

mysql -h mysql-petclinic-1.mysql.database.azure.com -u mysqladminuser -p --ssl-mode=REQUIRED \\

&#x20; -e "SHOW TABLES FROM petclinic;"



+---------------------+

| Tables\_in\_petclinic |

+---------------------+

| owners              |

| pets                |

| specialties         |

| types               |

| vet\_specialties     |

| vets                |

| visits              |

||
|-|





mysql -h mysql-petclinic-1.mysql.database.azure.com -u mysqladminuser -p --ssl-mode=REQUIRED petclinic \\

&#x20; -e "SELECT 'owners' t, COUNT(\*) c FROM owners

&#x20;     UNION ALL SELECT 'pets', COUNT(\*) FROM pets

&#x20;     UNION ALL SELECT 'visits', COUNT(\*) FROM visits

&#x20;     UNION ALL SELECT 'vets', COUNT(\*) FROM vets

&#x20;     UNION ALL SELECT 'types', COUNT(\*) FROM types

&#x20;     UNION ALL SELECT 'specialties', COUNT(\*) FROM specialties

&#x20;     UNION ALL SELECT 'vet\_specialties', COUNT(\*) FROM vet\_specialties;"



+-----------------+----+

| t               | c  |

+-----------------+----+

| owners          | 10 |

| pets            | 13 |

| visits          |  4 |

| vets            |  6 |

| types           |  6 |

| specialties     |  3 |

| vet\_specialties |  5 |

+-----------------+----+   





