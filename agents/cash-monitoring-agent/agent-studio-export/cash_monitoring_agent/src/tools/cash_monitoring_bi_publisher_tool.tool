{
  "toolId": "999000000000008",
  "$context": {
    "etag": "45"
  },
  "createdBy": "service.account",
  "toolCreatedDate": "2026-08-28",
  "toolCode": "CASH_MONITORING_BI_PUBLISHER_TOOL",
  "name": "Cash Monitoring BI Publisher Tool",
  "description": "Retrieves Cash Management bank statement balance and reconciliation data from Oracle BI Publisher for use by the Cash Monitoring Agent.",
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
          "description": "Runs the BI Publisher Cash Monitoring data model and retrieves bank statement balance and reconciliation data.",
          "name": "Run Cash Monitoring Data Model",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "",
              "name": "BANK_ACCOUNT",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/xmlpserver/services/v2/ReportService",
          "bodyTemplate": "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<soapenv:Envelope\n    xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\"\n    xmlns:v2=\"http://xmlns.oracle.com/oxp/service/v2\">\n\n  <soapenv:Header/>\n\n  <soapenv:Body>\n    <v2:runDataModel>\n\n      <v2:reportRequest>\n\n        <v2:byPassCache>true</v2:byPassCache>\n\n        <v2:flattenXML>false</v2:flattenXML>\n\n        <v2:parameterNameValues>\n          <v2:listOfParamNameValues>\n\n            <!-- Data Model Parameter -->\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n\n              <v2:name>P_BANK_ACCOUNT</v2:name>\n\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n\n              <v2:selectAll>false</v2:selectAll>\n\n              <v2:templateParam>false</v2:templateParam>\n\n              <v2:useNullForAll>false</v2:useNullForAll>\n\n              <v2:values>\n                <v2:item>{{BANK_ACCOUNT}}</v2:item>\n              </v2:values>\n            </v2:item>\n\n\n            <!-- OTBI Analysis Prompt Parameter -->\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n\n              <v2:name>SAW.PARAM._BANK_ACCOUNT___BANK_ACCOUNT_NAME_</v2:name>\n\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n\n              <v2:selectAll>false</v2:selectAll>\n\n              <v2:templateParam>false</v2:templateParam>\n\n              <v2:useNullForAll>false</v2:useNullForAll>\n\n              <v2:values>\n                <v2:item>{{BANK_ACCOUNT}}</v2:item>\n              </v2:values>\n            </v2:item>\n\n          </v2:listOfParamNameValues>\n        </v2:parameterNameValues>\n\n\n        <v2:reportAbsolutePath>/Custom/Financials/AI Agents/Cash Monitoring Bank Statement Balance DM.xdm</v2:reportAbsolutePath>\n\n        <v2:sizeOfDataChunkDownload>-1</v2:sizeOfDataChunkDownload>\n\n      </v2:reportRequest>\n\n\n      <v2:userID>{{BIP_USERNAME}}</v2:userID>\n\n      <v2:password>{{BIP_PASSWORD}}</v2:password>\n\n\n    </v2:runDataModel>\n\n  </soapenv:Body>\n\n</soapenv:Envelope>",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "Content-Type",
              "value": "text/xml; charset=UTF-8"
            },
            {
              "name": "SOAPAction",
              "value": "\"\""
            }
          ]
        },
        {
          "description": "Retrieves currency-wise consolidated bank cash positions from Oracle BI Publisher, including booked and available balances, bank account coverage, reconciliation status, and data-quality exceptions. Results are partial statement-based positions and must not be presented as total company cash.",
          "name": "Run Consolidated Cash Position",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "As-of date in MM-DD-YYYY",
              "name": "AS_OF_DATE",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "LEGAL_ENTITY_ID",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/xmlpserver/services/v2/ReportService",
          "bodyTemplate": "\n<soapenv:Envelope\n    xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\"\n    xmlns:v2=\"http://xmlns.oracle.com/oxp/service/v2\">\n\n  <soapenv:Header/>\n\n  <soapenv:Body>\n    <v2:runDataModel>\n      <v2:reportRequest>\n\n        <v2:byPassCache>true</v2:byPassCache>\n        <v2:flattenXML>false</v2:flattenXML>\n\n        <v2:parameterNameValues>\n          <v2:listOfParamNameValues>\n\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_AS_OF_DATE</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values>\n                <v2:item>{AS_OF_DATE}</v2:item>\n              </v2:values>\n            </v2:item>\n\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_LEGAL_ENTITY_ID</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values>\n                <v2:item>{LEGAL_ENTITY_ID}</v2:item>\n              </v2:values>\n            </v2:item>\n\n          </v2:listOfParamNameValues>\n        </v2:parameterNameValues>\n\n        <v2:reportAbsolutePath>/Custom/Financials/AI Agents/CORTEX_CASH_SUMMARY_DM_V1.xdm</v2:reportAbsolutePath>\n\n        <v2:sizeOfDataChunkDownload>-1</v2:sizeOfDataChunkDownload>\n\n      </v2:reportRequest>\n\n      <v2:userID>{{BIP_USERNAME}}</v2:userID>\n      <v2:password>{{BIP_PASSWORD}}</v2:password>\n\n    </v2:runDataModel>\n  </soapenv:Body>\n</soapenv:Envelope>\n",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "Content-Type",
              "value": "text/xml; charset=UTF-8"
            },
            {
              "name": "SOAPAction",
              "value": "\"\""
            }
          ]
        },
        {
          "description": "Runs CORTEX_AP_OUTFLOW_DM_V1: unpaid supplier installments per currency (overdue, due in window, later, on hold), top suppliers and the 25 most urgent installments.",
          "name": "Run AP Outflow Report",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "",
              "name": "P_TODAY",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_WINDOW_START",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_WINDOW_END",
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
              "name": "P_SUPPLIER_NAME",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_BU_NAME",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_LEGAL_ENTITY_ID",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/xmlpserver/services/v2/ReportService",
          "bodyTemplate": "<soapenv:Envelope\n    xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\"\n    xmlns:v2=\"http://xmlns.oracle.com/oxp/service/v2\">\n  <soapenv:Header/>\n  <soapenv:Body>\n    <v2:runDataModel>\n      <v2:reportRequest>\n        <v2:byPassCache>true</v2:byPassCache>\n        <v2:flattenXML>false</v2:flattenXML>\n        <v2:parameterNameValues>\n          <v2:listOfParamNameValues>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_TODAY</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_TODAY}</v2:item></v2:values>\n            </v2:item>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_WINDOW_START</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_WINDOW_START}</v2:item></v2:values>\n            </v2:item>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_WINDOW_END</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_WINDOW_END}</v2:item></v2:values>\n            </v2:item>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_CURRENCY</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_CURRENCY}</v2:item></v2:values>\n            </v2:item>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_SUPPLIER_NAME</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_SUPPLIER_NAME}</v2:item></v2:values>\n            </v2:item>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_BU_NAME</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_BU_NAME}</v2:item></v2:values>\n            </v2:item>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_LEGAL_ENTITY_ID</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_LEGAL_ENTITY_ID}</v2:item></v2:values>\n            </v2:item>\n          </v2:listOfParamNameValues>\n        </v2:parameterNameValues>\n        <v2:reportAbsolutePath>/Custom/Financials/AI Agents/CORTEX_AP_OUTFLOW_DM_V1.xdm</v2:reportAbsolutePath>\n        <v2:sizeOfDataChunkDownload>-1</v2:sizeOfDataChunkDownload>\n      </v2:reportRequest>\n      <v2:userID>{{BIP_USERNAME}}</v2:userID>\n      <v2:password>{{BIP_PASSWORD}}</v2:password>\n    </v2:runDataModel>\n  </soapenv:Body>\n</soapenv:Envelope>",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "Content-Type",
              "value": "text/xml; charset=UTF-8"
            },
            {
              "name": "SOAPAction",
              "value": "\"\""
            }
          ]
        },
        {
          "description": "Runs CORTEX_CASH_FORECAST_DM_V1: weekly expected customer receipts and supplier payments per currency, overdue amounts and top customers/suppliers.",
          "name": "Run Cash Forecast Report",
          "operationType": "POST",
          "parameterDefinitions": [
            {
              "dataType": "string",
              "description": "",
              "name": "P_TODAY",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_FORECAST_END",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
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
              "name": "P_BU_NAME",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            },
            {
              "dataType": "string",
              "description": "",
              "name": "P_LEGAL_ENTITY_ID",
              "isToken": true,
              "location": "body",
              "required": true,
              "requiredLocked": true,
              "source": "placeholder"
            }
          ],
          "resourcePath": "/xmlpserver/services/v2/ReportService",
          "bodyTemplate": "<soapenv:Envelope\n    xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\"\n    xmlns:v2=\"http://xmlns.oracle.com/oxp/service/v2\">\n  <soapenv:Header/>\n  <soapenv:Body>\n    <v2:runDataModel>\n      <v2:reportRequest>\n        <v2:byPassCache>true</v2:byPassCache>\n        <v2:flattenXML>false</v2:flattenXML>\n        <v2:parameterNameValues>\n          <v2:listOfParamNameValues>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_TODAY</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_TODAY}</v2:item></v2:values>\n            </v2:item>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_FORECAST_END</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_FORECAST_END}</v2:item></v2:values>\n            </v2:item>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_AUTHORIZED_BU_IDS</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_AUTHORIZED_BU_IDS}</v2:item></v2:values>\n            </v2:item>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_CURRENCY</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_CURRENCY}</v2:item></v2:values>\n            </v2:item>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_BU_NAME</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_BU_NAME}</v2:item></v2:values>\n            </v2:item>\n            <v2:item>\n              <v2:multiValuesAllowed>false</v2:multiValuesAllowed>\n              <v2:name>P_LEGAL_ENTITY_ID</v2:name>\n              <v2:refreshParamOnChange>false</v2:refreshParamOnChange>\n              <v2:selectAll>false</v2:selectAll>\n              <v2:templateParam>false</v2:templateParam>\n              <v2:useNullForAll>false</v2:useNullForAll>\n              <v2:values><v2:item>{P_LEGAL_ENTITY_ID}</v2:item></v2:values>\n            </v2:item>\n          </v2:listOfParamNameValues>\n        </v2:parameterNameValues>\n        <v2:reportAbsolutePath>/Custom/Financials/AI Agents/CORTEX_CASH_FORECAST_DM_V1.xdm</v2:reportAbsolutePath>\n        <v2:sizeOfDataChunkDownload>-1</v2:sizeOfDataChunkDownload>\n      </v2:reportRequest>\n      <v2:userID>{{BIP_USERNAME}}</v2:userID>\n      <v2:password>{{BIP_PASSWORD}}</v2:password>\n    </v2:runDataModel>\n  </soapenv:Body>\n</soapenv:Envelope>",
          "resourceType": "REST",
          "sampleQueries": [],
          "headers": [
            {
              "name": "Content-Type",
              "value": "text/xml; charset=UTF-8"
            },
            {
              "name": "SOAPAction",
              "value": "\"\""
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
