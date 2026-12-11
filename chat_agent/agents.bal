import ballerina/ai;

final ai:Agent aiAgent = check new (
    systemPrompt = {role: string `Customer Support Assistant`, instructions: string `Question and Answer`}, model = check ai:getDefaultModelProvider(), tools = []
);
