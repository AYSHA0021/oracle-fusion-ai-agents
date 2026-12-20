{
  "toolId": "999000000000001",
  "$context": {
    "etag": "5"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-08-13",
  "toolCode": "RUN_PYTHON_ON_SALES_DATA",
  "name": "Run Python On Sales Data",
  "description": "Runs Python/pandas code against the full sales dispatch dataset to compute totals, trends, and breakdowns. Input: python code as text. Output: printed result as text",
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
          "description": "Runs Python/pandas code against the sales dataset (df). Input: code as text. Returns printed output as text",
          "name": "Run_Python_On_Sales_Data",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "Python code to run against the sales dataframe (df). Use print() to return output.",
              "name": "code",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/sales/run_python",
          "bodyTemplate": "{\"code\": \"{code}\"}",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": []
        }
      ],
      "instanceURL": "https://intranet.example.com",
      "extensionId": "",
      "serviceConnectionId": "",
      "authInfo": {
        "type": "none",
        "credentialKey": "FAI_REST_TOOL_RUN_PYTHON_ON_SALES_DATA"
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
      "uiPatternSpec": "YES/NO",
      "uiPatternType": "",
      "userInputType": ""
    }
  },
  "restTool": [],
  "deepLinkTool": [],
  "retrievalDocuments": [],
  "messageDeliveryOptions": []
}
