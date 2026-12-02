# Architecture — SmartAssurance

## Vue en couches

Frontend (Thymeleaf) ⇄ Spring Boot (Controller → Service → Repository → Entity) ⇄ MySQL
⇄ Module AI Agent ⇄ API LLM externe

## Choix techniques
- Java 17 / Spring Boot 3.x
- MySQL 8 + JPA/Hibernate
- Spring Security + BCrypt, rôles ADMIN / GESTIONNAIRE
- Agent IA : package \`com.smartassurance.ai\`, appel API LLM
- Fallback : si API IA indisponible → score = règles seules
- Config : variables d'env (DB_*, AI_*)

## Packages
- config/       (SecurityConfig, DataInitializer)
- controller/   (AuthController, DemandeController, ClientController, AdminController, DashboardController)
- service/      (DemandeService, ClientService, ScoreService, UserService)
- repository/   (DemandeRepository, ClientRepository, UserRepository)
- entity/       (Utilisateur, Client, Assureur, DemandeRemboursement, enums)
- dto/          (DemandeDto, ScoreDto, AvisIaDto)
- rules/        (RiskRuleEngine, R1..R6)
- ai/           (FraudAgentService, AgentTools, AgentPrompt)
- exception/    (GlobalExceptionHandler)

## Flux score
1. DemandeService.save()
2. ScoreService.calculerRegles() → RiskRuleEngine (R1..R6)
3. FraudAgentService.analyser() → API LLM
4. scoreFinal = min(100, scoreRegles + scoreIA)
5. Niveau : Vert (0-39) / Orange (40-69) / Rouge (70-100)
