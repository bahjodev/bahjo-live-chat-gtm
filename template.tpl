___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "bahjo Live Chat",
  "categories": [
    "CHAT"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "bahjo"
  },
  "description": "Adds the bahjo live chat (AI assistant, team inbox, WhatsApp-style conversations) to your website. Enter your organization ID and widget key from bahjo: Settings, Web Chat, Install.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "organizationId",
    "displayName": "Organization ID",
    "simpleValueType": true,
    "help": "In bahjo: Settings, Web Chat, Install. It is the value after organizationId in the code shown there.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "widgetKey",
    "displayName": "Widget key",
    "simpleValueType": true,
    "help": "In bahjo: Settings, Web Chat, Install. It is the value after authToken in the code shown there.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "advanced",
    "displayName": "Advanced",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "serverUrl",
        "displayName": "bahjo address",
        "simpleValueType": true,
        "defaultValue": "https://bahjo.com",
        "help": "Leave as it is for bahjo cloud. Only the addresses https://bahjo.com and https://relay.bahjo.com are allowed.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const injectScript = require('injectScript');
const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const setInWindow = require('setInWindow');

// The address is checked here as well as by the permissions below, so a typo fails with a clear result
let server = data.serverUrl || 'https://bahjo.com';
while (server.length > 0 && server.charAt(server.length - 1) === '/') server = server.substring(0, server.length - 1);
const allowed = server === 'https://bahjo.com' || server.indexOf('https://relay.bahjo.com/') === 0;
if (!allowed || !data.organizationId || !data.widgetKey) {
  data.gtmOnFailure();
  return;
}

// A second tag firing (another trigger, a page view in a single-page app) must not start a second chat
if (copyFromWindow('bahjoChatStarted')) {
  data.gtmOnSuccess();
  return;
}

injectScript(server + '/widget/chat-widget.js', () => {
  setInWindow('bahjoChatStarted', true, true);
  callInWindow('ChatWidget.init', {
    apiUrl: server,
    organizationId: data.organizationId,
    authToken: data.widgetKey
  });
  data.gtmOnSuccess();
}, data.gtmOnFailure, 'bahjoChatWidget');


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://bahjo.com/widget/chat-widget.js"
              },
              {
                "type": 1,
                "string": "https://relay.bahjo.com/w/*/widget/chat-widget.js"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ChatWidget.init"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "bahjoChatStarted"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Loads the widget script and starts the chat
  code: |-
    mock('copyFromWindow', () => undefined);
    mock('setInWindow', (key, value) => {
      assertThat(key).isEqualTo('bahjoChatStarted');
    });
    mock('injectScript', (url, onSuccess, onFailure, cacheToken) => {
      assertThat(url).isEqualTo('https://bahjo.com/widget/chat-widget.js');
      onSuccess();
    });
    mock('callInWindow', (path, config) => {
      assertThat(path).isEqualTo('ChatWidget.init');
      assertThat(config).isEqualTo({apiUrl: 'https://bahjo.com', organizationId: 'org-1', authToken: 'key-1'});
    });
    runCode({organizationId: 'org-1', widgetKey: 'key-1', serverUrl: 'https://bahjo.com'});
    assertApi('setInWindow').wasCalled();
    assertApi('callInWindow').wasCalled();
    assertApi('gtmOnSuccess').wasCalled();
- name: Does not start a second chat
  code: |-
    mock('copyFromWindow', (key) => key === 'bahjoChatStarted' ? true : undefined);
    runCode({organizationId: 'org-1', widgetKey: 'key-1', serverUrl: 'https://bahjo.com'});
    assertApi('injectScript').wasNotCalled();
    assertApi('gtmOnSuccess').wasCalled();
- name: Refuses an address that is not bahjo's
  code: |-
    runCode({organizationId: 'org-1', widgetKey: 'key-1', serverUrl: 'https://example.com'});
    assertApi('injectScript').wasNotCalled();
    assertApi('gtmOnFailure').wasCalled();
- name: Fails without a widget key
  code: |-
    runCode({organizationId: 'org-1', widgetKey: '', serverUrl: 'https://bahjo.com'});
    assertApi('injectScript').wasNotCalled();
    assertApi('gtmOnFailure').wasCalled();


___NOTES___

Created for bahjo. The tag loads https://bahjo.com/widget/chat-widget.js once and starts the chat with the organization ID and widget key you enter.


