{
  "toolId": "999000000000011",
  "$context": {
    "etag": "17"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-10-12",
  "toolCode": "CORTEX_AR_OUTSTANDING_OVERDUE_DM",
  "name": "CORTEX_AR_OUTSTANDING_OVERDUE_DM",
  "description": ".",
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
          "description": ".",
          "name": "Run Invoice BIP Report",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "",
              "name": "P_AUTHORIZED_BU_IDS",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_ANALYTIC_TYPE",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_CUSTOMER_NAME",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_CUSTOMER_ACCOUNT",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_CURRENCY",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_TOP_N",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_MIN_OUTSTANDING",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_TRANSACTION_CLASS",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_DAYS_PAST_DUE_MIN",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/xmlpserver/services/v2/ReportService",
          "bodyTemplate": "\n<soapenv:Envelope\n  xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\"\n  xmlns:v2=\"http://xmlns.oracle.com/oxp/service/v2\">\n\n  <soapenv:Header/>\n\n  <soapenv:Body>\n    <v2:runDataModel>\n      <v2:reportRequest>\n\n        <v2:attributeFormat>xml</v2:attributeFormat>\n        <v2:flattenXML>false</v2:flattenXML>\n\n        <v2:parameterNameValues>\n          <v2:listOfParamNameValues>\n\n            <v2:item>\n              <v2:name>P_AUTHORIZED_BU_IDS</v2:name>\n              <v2:values>\n                <v2:item>{P_AUTHORIZED_BU_IDS}</v2:item>\n              </v2:values>\n            </v2:item>\n\n            <v2:item>\n              <v2:name>P_ANALYTIC_TYPE</v2:name>\n              <v2:values>\n                <v2:item>{P_ANALYTIC_TYPE}</v2:item>\n              </v2:values>\n            </v2:item>\n\n            <v2:item>\n              <v2:name>P_CUSTOMER_NAME</v2:name>\n              <v2:values>\n                <v2:item>{P_CUSTOMER_NAME}</v2:item>\n              </v2:values>\n            </v2:item>\n\n            <v2:item>\n              <v2:name>P_CUSTOMER_ACCOUNT</v2:name>\n              <v2:values>\n                <v2:item>{P_CUSTOMER_ACCOUNT}</v2:item>\n              </v2:values>\n            </v2:item>\n\n            <v2:item>\n              <v2:name>P_CURRENCY</v2:name>\n              <v2:values>\n                <v2:item>{P_CURRENCY}</v2:item>\n              </v2:values>\n            </v2:item>\n\n            <v2:item>\n              <v2:name>P_TOP_N</v2:name>\n              <v2:values>\n                <v2:item>{P_TOP_N}</v2:item>\n              </v2:values>\n            </v2:item>\n\n            <v2:item>\n              <v2:name>P_MIN_OUTSTANDING</v2:name>\n              <v2:values>\n                <v2:item>{P_MIN_OUTSTANDING}</v2:item>\n              </v2:values>\n            </v2:item>\n\n            <v2:item>\n              <v2:name>P_TRANSACTION_CLASS</v2:name>\n              <v2:values>\n                <v2:item>{P_TRANSACTION_CLASS}</v2:item>\n              </v2:values>\n            </v2:item>\n\n            <v2:item>\n              <v2:name>P_DAYS_PAST_DUE_MIN</v2:name>\n              <v2:values>\n                <v2:item>{P_DAYS_PAST_DUE_MIN}</v2:item>\n              </v2:values>\n            </v2:item>\n\n          </v2:listOfParamNameValues>\n        </v2:parameterNameValues>\n\n        <v2:reportAbsolutePath>/Custom/Financials/AI Agents/Receivables/CORTEX_AR_OUTSTANDING_OVERDUE_DM_V1.xdm</v2:reportAbsolutePath>\n\n        <v2:sizeOfDataChunkDownload>-1</v2:sizeOfDataChunkDownload>\n\n      </v2:reportRequest>\n\n<v2:userID>{{BIP_USERNAME}}</v2:userID>\n<v2:password>{{BIP_PASSWORD}}</v2:password>\n\n    </v2:runDataModel>\n  </soapenv:Body>\n</soapenv:Envelope>\n",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "Content-Type",
              "value": "text/xml"
            },
            {
              "name": "charset",
              "value": "UTF-8"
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
