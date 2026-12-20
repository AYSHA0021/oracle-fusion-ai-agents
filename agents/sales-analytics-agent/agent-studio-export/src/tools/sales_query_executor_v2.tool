{
  "toolId": "999000000000003",
  "$context": {
    "etag": "26"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-08-01",
  "toolCode": "SALES_QUERY_EXECUTOR_V2",
  "name": "Sales Query Executor V2",
  "description": "Executes secure read-only sales SQL queries against the approved sales view and returns structured JSON data for AI-powered sales analytics and reporting.",
  "family": "COMMON",
  "product": "OTHER",
  "type": "EXTERNAL_REST",
  "status": "PUBLISHED",
  "seededFlag": false,
  "version": 1,
  "userInputRequiredFlag": false,
  "userInputMessage": "",
  "subType": "",
  "namespace": "COMMON.OTHER",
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
          "description": "Executes a safe read-only sales SQL query and returns structured sales data for analysis.",
          "name": "executeSalesQuery",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "A complete read-only SELECT or WITH statement using sales_dispatch_mv@prod.",
              "name": "query",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/sales/run-query",
          "bodyTemplate": "{query}",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "Content-Type",
              "value": "text/plain"
            }
          ]
        }
      ],
      "instanceURL": "https://intranet.example.com",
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
