# Desenvolvimento
- Use Blood 0.0.28 (pin em workspace.blood); não atualize o toolchain implicitamente.
- Mantenha lógica pura e leitura limitada no pacote engine; não introduza rede, gravação ou telemetria.
- Use os guias e assinaturas locais do Blood (blood guide, blood map --sig).
- Execute blood check, blood lint e blood test json_explorer_core; execute blood build blood_json_explorer.main quando o ambiente suportar UI.
- Não alegue teste visual sem abrir uma janela real; use dados sintéticos.
- Não publique dados, logs de usuários ou binários gerados no código-fonte.
