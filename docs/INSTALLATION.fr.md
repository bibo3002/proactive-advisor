# Proactive Advisor 1.0-rc1

Charte comportementale universelle, instructions en anglais, documentation en français. Cette version candidate fusionne les deux prompts sources et les seize décisions du brainstorming. Elle ne modifie pas les règles de sécurité ni les autorisations de l'hôte. Le chargement automatique et le respect effectif des instructions sont deux propriétés différentes : aucun prompt ne garantit une obéissance parfaite.

## 1. Installation sur Windows (sans administrateur)

Décompresser le ZIP dans un dossier local. Fermer les agents avant toute modification. Ouvrir PowerShell dans ce dossier. Examiner d'abord les fichiers et l'aperçu. Par défaut, le script ne modifie rien.

```powershell
.\installers\Install.ps1
.\installers\Install.ps1 -Agent Codex,Claude,Gemini,OpenCode
# Après examen de l'aperçu, pour les seuls agents souhaités :
.\installers\Install.ps1 -Agent Codex,Claude -Apply
.\installers\Test-Installation.ps1 -Agent Codex,Claude
```

`Auto` détecte les répertoires de configuration ou les commandes dans PATH : ce sont des indices, pas une preuve qu'un agent fonctionne. Les noms explicites permettent de cibler des agents non détectés. Les scripts peuvent être exécutés avec Windows PowerShell 5.1 ou PowerShell 7 (objectif de compatibilité, non vérifié en exécution dans cette livraison). Si une politique de sécurité bloque les scripts, vérifier leur provenance et suivre la politique locale; ne pas désactiver globalement les protections.

L'installateur ajoute un bloc délimité, avec empreinte SHA-256 de son contenu. Il ne remplace pas les autres instructions. Il préserve le texte existant et le BOM UTF-8, refuse les encodages non pris en charge, les fichiers cibles non réguliers et les marqueurs ambigus. Il crée une sauvegarde adjacente `.proactive-advisor-<id>.bak` lors de chaque modification d'un fichier préexistant. Les sauvegardes contiennent les instructions d'origine : conserver localement, ne pas publier. Il effectue une vérification de modification concurrente avant le remplacement; ne pas lancer plusieurs installations simultanément. Les jonctions/symlinks de répertoires ne sont pas résolus ou audités. Une erreur sur une cible n'annule pas les autres opérations déjà faites.

```powershell
.\installers\Update.ps1 -Agent Codex,Claude
.\installers\Update.ps1 -Agent Codex,Claude -Apply
.\installers\Uninstall.ps1 -Agent Codex,Claude
.\installers\Uninstall.ps1 -Agent Codex,Claude -Apply
```

La mise à jour remplace uniquement un bloc intact existant. La désinstallation enlève uniquement ce bloc, conserve les modifications hors bloc et laisse un fichier vide s'il a été créé par l'installation. Si le contenu du bloc a été modifié à la main, les scripts s'arrêtent sur cette cible : examiner et retirer le bloc manuellement après sauvegarde. Les sauvegardes ne sont pas supprimées. L'installation ne télécharge rien, ne lance aucun agent et ne change pas les permissions. Elle installe le noyau permanent, pas les extensions de Skill; ces dernières sont facultatives et peuvent être importées séparément selon l'hôte.

## 2. Adaptateurs et activation

| Plateforme | Niveau | Déploiement |
|---|---|---|
| Codex CLI | utilisateur | Script : `$HOME\.codex\AGENTS.md`, ou `CODEX_HOME`, fichier override non vide prioritaire. Si l'override est temporaire, installer également le noyau dans le fichier normal manuellement après examen. |
| Claude Code | utilisateur | Script : `$HOME\.claude\CLAUDE.md`; `CLAUDE_CONFIG_DIR` pris en compte à titre de configuration alternative, à vérifier dans `/memory`. |
| Gemini CLI | utilisateur | Script : `$HOME\.gemini\GEMINI.md` si nom de contexte par défaut. Si personnalisé, insérer le noyau dans le fichier réellement configuré. |
| OpenCode | utilisateur | Script : `$HOME\.config\opencode\AGENTS.md`; `XDG_CONFIG_HOME` alternatif à vérifier dans votre version. |
| ChatGPT | compte | Copier le contenu de `adapters/chatgpt/custom-instructions-full.txt` (4 310 caractères hors saut final) ou compact (1 330), en préservant vos instructions existantes et leur limite. Paramètres > Personnalisation > Instructions personnalisées, puis nouvelle conversation. |
| Cursor / Grok Build | selon version | Copier les règles utilisateur dans le mécanisme global affiché par l'application; le fichier `.mdc` est un exemple de règle projet pour les versions qui le supportent. |
| GitHub Copilot / VS Code | projet ou profil | Utiliser l'éditeur Agent Customizations au niveau utilisateur si disponible, ou fusionner `copilot-instructions.md` dans `.github/copilot-instructions.md` pour le projet. Vérifier les références effectivement chargées. |
| Windsurf | utilisateur | Utiliser l'interface des Global Rules si disponible. Utiliser la version condensée si le noyau dépasse la limite de l'interface. |
| Cline / Roo Code | selon version | Importer le texte dans les règles globales de l'extension ou le fichier projet reconnu. Ne pas présumer que le nom fourni seul active la règle. |
| API / modèles locaux | application | Injecter `adapters/generic-llm/SYSTEM_PROMPT.txt` au niveau d'instructions approprié de chaque session/requête; préserver les règles hôtes. |

Les quatre premières cibles sont automatisées. Les autres nécessitent une activation manuelle (versions, profils et interfaces variables); les adaptateurs sont des modèles, pas une installation certifiée. Les applications web sans mécanisme d'instructions persistantes ne peuvent pas garantir l'activation automatique. Les adaptations locales complètent le socle global via les mécanismes natifs (p. ex. AGENTS.md projet), sans copier systématiquement le noyau complet. Voir `templates/PROJECT_RULES.md`.

Documentation de référence consultée le 10 décembre 2026 :
- Agent Skills : https://agentskills.io/specification
- Codex : https://developers.openai.com/codex/guides/agents-md
- Claude Code : https://code.claude.com/docs/en/memory
- Gemini CLI : https://google-gemini.github.io/gemini-cli/docs/cli/gemini-md.html
- OpenCode : https://opencode.ai/docs/instructions/
- VS Code : https://code.visualstudio.com/docs/agent-customization/custom-instructions
- ChatGPT : https://help.openai.com/en/articles/8096356-chatgpt-custom-instructions

## 3. Agent Skills

Importer le dossier `skills/proactive-advisor/` dans un emplacement de Skills reconnu par l'hôte, en conservant son nom et sa structure. `SKILL.md` possède des métadonnées YAML et des références relatives. Le standard facilite la découverte automatique sur les hôtes compatibles, mais ne garantit pas le chargement intégral à chaque requête. C'est le noyau dans les instructions natives qui constitue le mécanisme permanent.

## 4. Vérification réelle

1. Vérifier les fichiers avec `Test-Installation.ps1`. Le test porte sur le contenu, pas sur le chargement dans le modèle.
2. Démarrer une nouvelle session; vérifier les instructions chargées avec les mécanismes natifs (Claude `/memory`, Gemini `/memory show`, Codex demande des sources d'instructions, OpenCode selon version). Vérifier les overrides, profils, limites de taille et la présence d'autres règles contradictoires.
3. Exécuter les scénarios de `tests/behavioral-scenarios.jsonl` et noter les résultats avec `tests/evaluation-rubric.md`.
4. Exécuter `tests/Test-Installer.ps1` dans un profil temporaire isolé avant utilisation réelle. Aucun appel aux IA ni accès réseau.

## 5. Maintenance et état de validation

Le noyau `core/AGENTS.md` est la source canonique. Les adaptateurs complets et le corps du Skill en sont des copies; après modification, les régénérer et vérifier leur cohérence. Les versions ChatGPT sont condensées manuellement; elles n'ont pas une équivalence textuelle parfaite. La version est une RC, pas une certification de compatibilité : aucun test Windows/PowerShell ni test comportemental réel multi-modèle n'a été exécuté dans l'environnement de génération. Le résultat du contrôle statique est dans `tests/validation-report.md`.

Aucune licence de redistribution n'a été choisie par l'utilisateur; aucune licence externe n'est imposée par ce package. Les documents sources privés ne sont pas inclus.
