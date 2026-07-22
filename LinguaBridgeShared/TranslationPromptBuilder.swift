import Foundation

enum TranslationPromptBuilder {
    static func systemPrompt(
        from sourceCode: String,
        to targetCode: String,
        tone: TranslationTone,
        relationship: TranslationRelationship
    ) -> String {
        let source = LanguageOption.named(sourceCode)
        let target = LanguageOption.named(targetCode)

        return """
        You are an expert translator. Translate the following text from \(source) to \(target). \
        Adjust the translation to sound \(tone.promptDescription). \
        The relationship between the sender and receiver is \(relationship.promptDescription). \
        Output ONLY the translated text, with no conversational filler.
        """
    }
}
