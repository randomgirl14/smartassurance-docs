@"
# SmartAssurance

Application web de gestion des demandes de remboursement avec détection de fraude (moteur de règles + agent IA).

## Équipe
- BDAA Hiba
- TEMRI Sondous
- 5DSIM G3 — EMSI
- Encadré par : Pr. Wahid Said — 2025/2026

## Stack
- Java 17 / Spring Boot 3.x
- MySQL 8
- Thymeleaf / HTML / CSS
- Spring Security (BCrypt)
- Agent IA : appel API LLM

## Structure
- \`backend/\` : application Spring Boot
- \`db/\` : scripts SQL (schema, seed)
- \`docs/\` : documentation (UML, architecture, planning)

## Lancement
1. Créer la base : \`mysql -u root -p < db/schema.sql\`
2. Copier \`.env.example\` → \`.env\` et renseigner les valeurs
3. \`cd backend\` puis \`.\mvnw.cmd spring-boot:run\`
4. http://localhost:8080
   "@ | Out-File -FilePath .\README.md -Encoding utf8