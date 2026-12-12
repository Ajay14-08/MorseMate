
package com.morsemate;

import java.util.HashMap;
import java.util.Map;

public class MorseService
{
    private static final HashMap<String, String> textToMorse = new HashMap<>();
    private static final HashMap<String, String> morseToText = new HashMap<>();

    // Initialise the Morse dictionaries once
    static
    {
        // Alphabets
        textToMorse.put("A", ".-");
        textToMorse.put("B", "-...");
        textToMorse.put("C", "-.-.");
        textToMorse.put("D", "-..");
        textToMorse.put("E", ".");
        textToMorse.put("F", "..-.");
        textToMorse.put("G", "--.");
        textToMorse.put("H", "....");
        textToMorse.put("I", "..");
        textToMorse.put("J", ".---");
        textToMorse.put("K", "-.-");
        textToMorse.put("L", ".-..");
        textToMorse.put("M", "--");
        textToMorse.put("N", "-.");
        textToMorse.put("O", "---");
        textToMorse.put("P", ".--.");
        textToMorse.put("Q", "--.-");
        textToMorse.put("R", ".-.");
        textToMorse.put("S", "...");
        textToMorse.put("T", "-");
        textToMorse.put("U", "..-");
        textToMorse.put("V", "...-");
        textToMorse.put("W", ".--");
        textToMorse.put("X", "-..-");
        textToMorse.put("Y", "-.--");
        textToMorse.put("Z", "--..");

        // Numbers
        textToMorse.put("0", "-----");
        textToMorse.put("1", ".----");
        textToMorse.put("2", "..---");
        textToMorse.put("3", "...--");
        textToMorse.put("4", "....-");
        textToMorse.put("5", ".....");
        textToMorse.put("6", "-....");
        textToMorse.put("7", "--...");
        textToMorse.put("8", "---..");
        textToMorse.put("9", "----.");

        // Build the reverse dictionary
        for (Map.Entry<String, String> entry : textToMorse.entrySet())
        {
            morseToText.put(entry.getValue(), entry.getKey());
        }
    }

    private static boolean isValidInput(char ch)
    {
        if(ch != ' ' && ((ch >= 'A' && ch <= 'Z') || (ch >= '0' && ch <= '9')))
        {
            return true;
        }

        return false;
    }

    // TEXT TO MORSE
    public static String encode(String text)
    {
        if(text == null || text.trim().isEmpty())
        {
            return null;
        }

        text = text.trim().toUpperCase();

        StringBuilder result = new StringBuilder();

        String[] words = text.split("\\s+");

        for(int i = 0; i < words.length; i++)
        {
            for(int j = 0; j < words[i].length(); j++)
            {
                char ch = words[i].charAt(j);

                if(isValidInput(ch))
                {
                    result.append(textToMorse.get(String.valueOf(ch)));

                    if(j != words[i].length() - 1)
                    {
                        result.append(" ");
                    }
                }
                else
                {
                    return null;
                }
            }

            if(i != words.length - 1)
            {
                result.append(" / ");
            }
        }

        return result.toString();
    }

    // MORSE TO TEXT
    public static String decode(String morse)
    {
        if (morse == null || morse.trim().isEmpty())
        {
            return null;
        }

        StringBuilder result = new StringBuilder();

        String[] symbols = morse.trim().split("\\s+");

        for (int i = 0; i < symbols.length; i++)
        {
            if (symbols[i].equals("/"))
            {
                result.append(" ");
            }
            else if (morseToText.containsKey(symbols[i]))
            {
                result.append(morseToText.get(symbols[i]));
            }
            else
            {
                return null;
            }
        }

        return result.toString();
    }
}
