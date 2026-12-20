{
  "toolId": "999000000000010",
  "$context": {
    "etag": "15"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-08-31",
  "toolCode": "GETEXTERNALCASHTRANSACTIONS",
  "name": "GetExternalCashTransactions",
  "description": "Retrieves external cash transactions from Oracle Fusion Cash Management, including bank account, transaction amount, currency, transaction date, transaction type, reference information, and status. This tool is used by the Cash Monitoring Agent to analyze external cash movements, reconciliation items, liquidity changes, and non-AR/non-AP cash transactions.",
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
          "description": "Retrieves external cash transaction records from Oracle Fusion Cash Management for cash movement, reconciliation, liquidity, and bank account analysis.",
          "name": "FetchExternalCashTransactions",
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
          "resourcePath": "/fscmRestApi/resources/11.13.18.05/cashExternalTransactions?q={q}&limit=500&onlyData=true&orderBy=TransactionDate:desc",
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
        "credentialKey": "FAI_REST_TOOL_GETEXTERNALCASHTRANSACTIONS",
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
