
// CRIAÇÃO DO MODELO

// 1. Limpar banco de dados existente (CUIDADO: apaga tudo)
MATCH (n) DETACH DELETE n;

// 2. Criar Especialidades
CREATE (e1:Especialidade {nome: 'Pediatria'})
CREATE (e2:Especialidade {nome: 'Oftalmologia'})
CREATE (e3:Especialidade {nome: 'Cardiologia'})

// 3. Criar Planos de Saúde
CREATE (p1:PlanoDeSaude {nome: 'Saúde Total'})
CREATE (p2:PlanoDeSaude {nome: 'Bem Estar'})
CREATE (p3:PlanoDeSaude {nome: 'Vida Segura'})

// 4. Criar Hospitais
CREATE (h1:Hospital {nome: 'Hospital Central'})
CREATE (h2:Hospital {nome: 'Santa Casa'})
CREATE (h3:Hospital {nome: 'Hospital do Coração'})
CREATE (h4:Hospital {nome: 'Clínica da Visão'})
CREATE (h5:Hospital {nome: 'Hospital Infantil'})

// 5. Criar Médicos e definir relacionamentos (Especialidade, Hospital, Plano)

// Dr. Silva (Cardiologista)
CREATE (m1:Medico {nome: 'Dr. Silva'})
CREATE (m1)-[:TEM_ESPECIALIDADE]->(e3)
CREATE (m1)-[:ATENDE_EM]->(h1)
CREATE (m1)-[:ATENDE_EM]->(h3)
CREATE (m1)-[:ACEITA]->(p1)
CREATE (m1)-[:ACEITA]->(p2)

// Dra. Carla (Cardiologista)
CREATE (m2:Medico {nome: 'Dra. Carla'})
CREATE (m2)-[:TEM_ESPECIALIDADE]->(e3)
CREATE (m2)-[:ATENDE_EM]->(h3)
CREATE (m2)-[:ACEITA]->(p3)

// Dr. Beto (Pediatra)
CREATE (m3:Medico {nome: 'Dr. Beto'})
CREATE (m3)-[:TEM_ESPECIALIDADE]->(e1)
CREATE (m3)-[:ATENDE_EM]->(h5)
CREATE (m3)-[:ATENDE_EM]->(h2)
CREATE (m3)-[:ACEITA]->(p1)
CREATE (m3)-[:ACEITA]->(p3)

// Dra. Ana (Pediatra)
CREATE (m4:Medico {nome: 'Dra. Ana'})
CREATE (m4)-[:TEM_ESPECIALIDADE]->(e1)
CREATE (m4)-[:ATENDE_EM]->(h1)
CREATE (m4)-[:ATENDE_EM]->(h5)
CREATE (m4)-[:ACEITA]->(p2)

// Dr. Jorge (Oftalmologista)
CREATE (m5:Medico {nome: 'Dr. Jorge'})
CREATE (m5)-[:TEM_ESPECIALIDADE]->(e2)
CREATE (m5)-[:ATENDE_EM]->(h4)
CREATE (m5)-[:ACEITA]->(p1)

// Dra. Lucia (Oftalmologista)
CREATE (m6:Medico {nome: 'Dra. Lucia'})
CREATE (m6)-[:TEM_ESPECIALIDADE]->(e2)
CREATE (m6)-[:ATENDE_EM]->(h2)
CREATE (m6)-[:ATENDE_EM]->(h4)
CREATE (m6)-[:ACEITA]->(p2)
CREATE (m6)-[:ACEITA]->(p3)

// 6. Criar Pacientes e associar Planos
CREATE (pac1:Paciente {nome: 'João'})-[:POSSUI_PLANO]->(p1)
CREATE (pac2:Paciente {nome: 'Maria'})-[:POSSUI_PLANO]->(p2)
CREATE (pac3:Paciente {nome: 'Pedro'})-[:POSSUI_PLANO]->(p3)
CREATE (pac4:Paciente {nome: 'Lucas'})-[:POSSUI_PLANO]->(p1)
CREATE (pac5:Paciente {nome: 'Julia'})-[:POSSUI_PLANO]->(p2)

// 7. Criar Histórico de Consultas (Relacionamento com propriedade Data)
CREATE (pac1)-[:CONSULTOU {data: '2023-10-01'}]->(m1)
CREATE (pac1)-[:CONSULTOU {data: '2023-11-15'}]->(m5)
CREATE (pac2)-[:CONSULTOU {data: '2023-09-20'}]->(m6)
CREATE (pac2)-[:CONSULTOU {data: '2023-12-05'}]->(m4)
CREATE (pac3)-[:CONSULTOU {data: '2023-08-10'}]->(m2)
CREATE (pac3)-[:CONSULTOU {data: '2023-10-30'}]->(m3)
CREATE (pac4)-[:CONSULTOU {data: '2023-11-01'}]->(m1)
CREATE (pac4)-[:CONSULTOU {data: '2023-11-20'}]->(m3)
CREATE (pac5)-[:CONSULTOU {data: '2023-12-01'}]->(m4)
CREATE (pac5)-[:CONSULTOU {data: '2023-12-10'}]->(m6)