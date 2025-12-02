
// CONSULTAS (QUERIES)

// Grafo total com arestas
MATCH (n)
OPTIONAL MATCH (n)-[r]->()
RETURN n, r

// A. Listar médicos de uma especialidade específica (Ex: Cardiologia)
MATCH (m:Medico)-[:TEM_ESPECIALIDADE]->(e:Especialidade {nome: 'Cardiologia'})
RETURN m.nome AS Medico, e.nome AS Especialidade;

// B. Encontrar médicos que aceitam um determinado plano de saúde (Ex: Saúde Total)
MATCH (m:Medico)-[:ACEITA]->(p:PlanoDeSaude {nome: 'Saúde Total'})
RETURN m.nome AS Medico, p.nome AS Plano;

// C. Listar hospitais e os médicos que atendem neles
// Utilizamos 'collect' para agrupar os nomes dos médicos na mesma linha do hospital
MATCH (h:Hospital)<-[:ATENDE_EM]-(m:Medico)
RETURN h.nome AS Hospital, collect(m.nome) AS ListaDeMedicos;

// D. Obter todas as consultas de um paciente (Ex: João)
MATCH (p:Paciente {nome: 'João'})-[r:CONSULTOU]->(m:Medico)
RETURN p.nome AS Paciente, m.nome AS Medico, r.data AS DataConsulta;

// E. Listar especialidades disponíveis em determinado hospital (Ex: Hospital Infantil)
MATCH (h:Hospital {nome: 'Hospital Infantil'})<-[:ATENDE_EM]-(m:Medico)-[:TEM_ESPECIALIDADE]->(e:Especialidade)
RETURN DISTINCT h.nome AS Hospital, e.nome AS EspecialidadeDisponivel;

// F. Listar médicos que podem atender ao plano de um paciente específico (Ex: Maria)
// Caminho: Paciente -> Plano -> Médico
MATCH (pac:Paciente {nome: 'Maria'})-[:POSSUI_PLANO]->(plano)<-[:ACEITA]-(med:Medico)
RETURN pac.nome AS Paciente, plano.nome AS Plano, med.nome AS MedicoCompativel;

// G. Exibir o total de consultas realizadas por médico
MATCH (m:Medico)<-[r:CONSULTOU]-()
RETURN m.nome AS Medico, count(r) AS TotalConsultas
ORDER BY TotalConsultas DESC;