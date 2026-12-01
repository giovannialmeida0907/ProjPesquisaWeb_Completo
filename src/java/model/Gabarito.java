package model;

import java.util.Locale;

/**
 * Gabarito do Ciber Desafio: enunciado, alternativas e resposta correta de cada questao.
 * Os textos abaixo precisam ser iguais aos de Cadastro.html (formulario estatico).
 * Para mudar a resposta certa de uma questao, altere apenas o vetor CORRETAS.
 */
public class Gabarito {

    public static final String[] ENUNCIADOS = {
        "Um funcionário recebe um e-mail aparentemente enviado pelo setor de RH, solicitando que atualize sua senha por meio de um link. O endereço do remetente possui um domínio ligeiramente diferente do oficial. Qual é a atitude mais adequada?",
        "Qual é a principal vantagem de utilizar um gerenciador de senhas?",
        "Um usuário instala um aplicativo aparentemente legítimo, mas ele solicita acesso à câmera, microfone, contatos e localização sem que essas permissões sejam necessárias. Qual é o principal risco?",
        "Qual alternativa descreve corretamente a diferença entre autenticação e autorização?",
        "Uma empresa percebe que diversos computadores começaram a apresentar arquivos inacessíveis e uma mensagem exigindo pagamento em criptomoedas. Qual ameaça provavelmente está ocorrendo?",
        "Por que utilizar HTTPS não garante que um site seja confiável?",
        "Um funcionário recebe uma ligação de alguém que afirma ser do suporte técnico e solicita sua senha para realizar uma manutenção urgente. Qual técnica de ataque está sendo utilizada?",
        "Qual é a principal finalidade de uma política de menor privilégio em uma organização?"
    };

    public static final String[][] ALTERNATIVAS = {
        {
            "Clicar no link e verificar se o site possui logotipo da empresa.",
            "Responder ao e-mail solicitando confirmação.",
            "Acessar o sistema diretamente pelo endereço oficial e comunicar o possível phishing.",
            "Encaminhar o link para colegas verificarem se funciona."
        },
        {
            "Permitir o armazenamento de senhas únicas e complexas, protegidas por uma credencial principal.",
            "Eliminar completamente a possibilidade de invasões.",
            "Dispensar a utilização de autenticação multifator.",
            "Compartilhar automaticamente todas as senhas entre usuários."
        },
        {
            "Redução da velocidade de carregamento das páginas.",
            "Aumento do consumo de armazenamento.",
            "Impedimento de atualizações futuras",
            "Coleta indevida de informações e possível violação de privacidade."
        },
        {
            "Autenticação define permissões, enquanto autorização verifica a identidade",
            "Autenticação verifica quem é o usuário, enquanto autorização determina o que ele pode acessar.",
            "Ambas representam exatamente o mesmo processo.",
            "Autorização é utilizada exclusivamente para proteger redes Wi-Fi."
        },
        {
            "Spyware.",
            "Adware.",
            "Ransomware.",
            "Keylogger."
        },
        {
            "Porque o HTTPS apenas protege a comunicação por criptografia, não garantindo que o proprietário do site seja legítimo.",
            "Porque o HTTPS funciona somente em redes privadas.",
            "Porque qualquer site HTTPS é automaticamente livre de vírus.",
            "Porque o HTTPS não utiliza certificados digitais."
        },
        {
            "SQL Injection.",
            "DDoS.",
            "Spoofing de DNS.",
            "Engenharia social."
        },
        {
            "Garantir que todos os funcionários tenham acesso administrativo.",
            "Limitar os acessos de cada usuário ao mínimo necessário para suas funções.",
            "Impedir que funcionários utilizem computadores pessoais.",
            "Eliminar a necessidade de monitoramento dos sistemas."
        }
    };

    
    public static final int[] CORRETAS = {3, 1, 4, 2, 3, 1, 4, 2};

    public static int total() {
        return CORRETAS.length;
    }

   
    public static int contarAcertos(int[] respostas) {
        int acertos = 0;
        for (int i = 0; i < CORRETAS.length && i < respostas.length; i++) {
            if (respostas[i] == CORRETAS[i]) {
                acertos++;
            }
        }
        return acertos;
    }

   
    public static double calcularNota(int acertos) {
        return acertos * 10.0 / total();
    }

    
    public static String formatarNota(int acertos) {
        return String.format(Locale.forLanguageTag("pt-BR"), "%.1f", calcularNota(acertos));
    }

    public static int percentual(int acertos) {
        return acertos * 100 / total();
    }

    
    public static String nivel(int acertos) {
        return nivelPorPercentual(percentual(acertos));
    }

    public static String nivelPorPercentual(int p) {
        if (p >= 75) {
            return "alta";
        }
        if (p >= 50) {
            return "media";
        }
        return "baixa";
    }

   
    public static double mediaNota(int somaAcertos, int entrevistados) {
        if (entrevistados == 0) {
            return 0;
        }
        return somaAcertos * 10.0 / (entrevistados * total());
    }

    
    public static int arredondar(int parte, int totalGeral) {
        if (totalGeral == 0) {
            return 0;
        }
        return (int) Math.round(parte * 100.0 / totalGeral);
    }

    
    public static String formatarDecimal(double valor) {
        return String.format(Locale.forLanguageTag("pt-BR"), "%.1f", valor);
    }

    
    public static String formatarPercentual(int parte, int totalGeral) {
        if (totalGeral == 0) {
            return "0%";
        }
        double p = parte * 100.0 / totalGeral;
        if (Math.abs(p - Math.rint(p)) < 0.05) {
            return String.format(Locale.forLanguageTag("pt-BR"), "%.0f%%", p);
        }
        return String.format(Locale.forLanguageTag("pt-BR"), "%.1f%%", p);
    }

    public static String mensagem(int acertos) {
        if (acertos == total()) {
            return "Gabarito completo! Nenhuma questão errada.";
        }
        String nivel = nivel(acertos);
        if (nivel.equals("alta")) {
            return "Excelente! Você domina o assunto.";
        }
        if (nivel.equals("media")) {
            return "Bom resultado, mas dá para melhorar. Revise as questões erradas.";
        }
        return "Vale estudar mais o tema e tentar de novo.";
    }
}
