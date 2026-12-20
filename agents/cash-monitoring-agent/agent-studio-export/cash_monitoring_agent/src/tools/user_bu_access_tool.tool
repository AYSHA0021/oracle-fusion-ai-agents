{
  "toolId": "999000000000007",
  "$context": {
    "etag": "12"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-10-07",
  "toolCode": "USER_BU_ACCESS_TOOL",
  "name": "USER_BU_ACCESS_TOOL",
  "description": "USER_BU_ACCESS_TOOL is an External REST tool that enables agents to access and manage user business unit permissions within the Receivables product. It should be used when updating or retrieving user access rights related to financial receivables operations.",
  "family": "FIN",
  "product": "RECEIVABLES",
  "type": "EXTERNAL_REST",
  "status": "PUBLISHED",
  "seededFlag": false,
  "version": 1,
  "userInputRequiredFlag": false,
  "userInputMessage": "",
  "subType": "",
  "namespace": "FIN.RECEIVABLES",
  "specification": {
    "customFlag": false,
    "jsonSchemaName": "Tool.spec",
    "jsonSchemaVersion": "1",
    "businessObjectMetadata": {
      "functions": []
    },
    "externalRestMetadata": {
      "endpoints": [
        {
          "description": "USER_BU_ACCESS_TOOL",
          "name": "Run BU Access Report",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "",
              "name": "P_USERNAME",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/xmlpserver/services/v2/ReportService",
          "bodyTemplate": "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n\n<soapenv:Envelope\n    xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\"\n    xmlns:v2=\"http://xmlns.oracle.com/oxp/service/v2\">\n\n  <soapenv:Header/>\n\n  <soapenv:Body>\n\n    <v2:runDataModel>\n\n      <v2:reportRequest>\n\n        <v2:byPassCache>true</v2:byPassCache>\n\n        <v2:flattenXML>false</v2:flattenXML>\n\n        <v2:parameterNameValues>\n\n          <v2:listOfParamNameValues>\n\n            <v2:item>\n\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n\n              <v2:name>P_USERNAME</v2:name>\n\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n\n              <v2:selectAll>false</v2:selectAll>\n\n              <v2:templateParam>false</v2:templateParam>\n\n              <v2:useNullForAll>false</v2:useNullForAll>\n\n              <v2:values>\n                <v2:item>{P_USERNAME}</v2:item>\n              </v2:values>\n\n            </v2:item>\n\n          </v2:listOfParamNameValues>\n\n        </v2:parameterNameValues>\n\n\n        <v2:reportAbsolutePath>/Custom/Financials/AI Agents/Receivables/CORTEX_USER_BU_ACCESS_DM.xdm</v2:reportAbsolutePath>\n\n        <v2:sizeOfDataChunkDownload>-1</v2:sizeOfDataChunkDownload>\n\n      </v2:reportRequest>\n\n      <v2:userID>{{BIP_USERNAME}}</v2:userID>\n\n      <v2:password>{{BIP_PASSWORD}}</v2:password>\n\n    </v2:runDataModel>\n\n  </soapenv:Body>\n\n</soapenv:Envelope>",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "Content-Type",
              "value": "text/xml"
            },
            {
              "name": "chartset",
              "value": "UTF-8"
            },
            {
              "name": "Accept",
              "value": "text/xml"
            }
          ]
        }
      ],
      "instanceURL": "https://your-pod.fa.ocs.oraclecloud.com",
      "extensionId": "",
      "serviceConnectionId": "",
      "authInfo": {
        "type": "none"
      }
    },
    "mcpConfig": {
      "credentialId": "",
      "credentialType": "none",
      "instanceURL": "",
      "tools": [],
      "type": "sse"
    },
    "kmConnectorConfig": {
      "connectorReferenceKey": "",
      "externalDocId": "",
      "externalDocVersionId": "",
      "type": "",
      "filters": [],
      "tools": []
    },
    "ragDocumentMetadata": {
      "authorization": {},
      "content": {},
      "contentArray": []
    },
    "sourceObjectCode": "",
    "uiInput": {
      "responseSpec": "",
      "uiPatternSpec": "",
      "uiPatternType": "",
      "userInputType": ""
    }
  },
  "restTool": [],
  "deepLinkTool": [],
  "retrievalDocuments": [],
  "messageDeliveryOptions": []
}
