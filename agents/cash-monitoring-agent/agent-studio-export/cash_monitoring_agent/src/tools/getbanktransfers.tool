{
  "toolId": "999000000000009",
  "$context": {
    "etag": "17"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-08-31",
  "toolCode": "GETBANKTRANSFERS",
  "name": "GetBankTransfers",
  "description": "Fetches bank account transfer records with amounts, accounts, dates, and status.",
  "family": "FIN",
  "product": "CASH_MANAGEMENT",
  "type": "EXTERNAL_REST",
  "status": "PUBLISHED",
  "seededFlag": false,
  "version": 1,
  "userInputRequiredFlag": false,
  "userInputMessage": "",
  "subType": "",
  "namespace": "FIN.CASH_MANAGEMENT",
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
          "description": "Returns bank account transfer records filtered by account, business unit, or status.",
          "name": "GetBankTransfers",
          "operationType": "GET",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "",
              "name": "q",
              "isToken": true,
              "location": "query",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/fscmRestApi/resources/11.13.18.05/cashBankAccountTransfers?q={q}&limit=500&onlyData=true&orderBy=TransactionDate:desc",
          "bodyTemplate": "",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "REST-Framework-Version",
              "value": "2"
            }
          ]
        }
      ],
      "instanceURL": "https://your-pod.fa.ocs.oraclecloud.com",
      "extensionId": "",
      "serviceConnectionId": "",
      "authInfo": {
        "type": "basic",
        "credentialKey": "FAI_REST_TOOL_GETBANKTRANSFERS",
        "userName": "service.account"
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
