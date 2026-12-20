{
  "toolId": "999000000000002",
  "$context": {
    "etag": "7"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-08-13",
  "toolCode": "VOLUME_FORECAST_TOOL",
  "name": "Volume Forecast Tool",
  "description": "Description\nForecasts total monthly dispatch volume (meters) for the next N months, optionally under a given price assumption.",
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
          "description": "Get the volume forecast for the next N months.",
          "name": "getVolumeForecast",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "integer",
              "description": "How many months ahead to forecast (1-12). Default 3",
              "name": "months",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "number",
              "description": "Optional. Assumed flat USD price for all forecast months. Omit to use last known price",
              "name": "price",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/sales/forecast",
          "bodyTemplate": "{\"months\": {months}, \"price\": {price}}",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": []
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
