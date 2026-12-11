import ballerina/ai;
import ballerina/http;

listener ai:Listener aiAgentListener = new (listenOn = check http:getDefaultListener());

service /ai\-agent on aiAgentListener {
    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
        string stringResult = check aiAgent.run(request.message, sessionId = request.sessionId);
        return {message: stringResult};
    }
}
