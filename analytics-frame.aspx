<!doctype html>
<%@ Register Tagprefix="SharePoint" Namespace="Microsoft.SharePoint.WebControls" Assembly="Microsoft.SharePoint, Version=16.0.0.0, Culture=neutral, PublicKeyToken=71e9bce111e9429c" %>
<html xmlns:mso="urn:schemas-microsoft-com:office:office" xmlns:msdt="uuid:C2F41010-65B3-11d1-A29F-00AA00C14882">
  <%@ Register Tagprefix="SharePoint" Namespace="Microsoft.SharePoint.WebControls" Assembly="Microsoft.SharePoint, Version=16.0.0.0, Culture=neutral, PublicKeyToken=71e9bce111e9429c" %>
<head>
    <meta charset="utf-8" />
    <meta  name="referrer" content="origin" />
    <script>
      /* jshint ignore:start */
      // jscs:disable
      // https://gist.github.com/982883
      var uuid = function(a) {
        return a           // if the placeholder was passed, return
          ? (              // a random number from 0 to 15
            a ^            // unless b is 8,
            Math.random()  // in which case
            * 16           // a random number from
            >> a/4         // 8 to 11
            ).toString(16) // in hexadecimal
          : (              // or otherwise a concatenated string:
            [1e7] +        // 10000000 +
            -1e3 +         // -1000 +
            -4e3 +         // -4000 +
            -8e3 +         // -80000000 +
            -1e11          // -100000000000,
            ).replace(     // replacing
              /[018]/g,    // zeroes, ones, and eights with
              uuid         // random hex digits
            );
      };

      window.frameHash = window.location.hash.replace(/^#/, '');

      var postToParent = function(message) {
        if (window.parent.postMessage != null) {
          window.parent.postMessage(message, '*');
        }
      };

      var onDidReceiveMessage = function(e) {
        if (e.data.id === frameHash) {
          var xhr = new XMLHttpRequest(),
              now = new Date(),
              data = {
                messageId: uuid(),
                sentAt: now.toISOString(),
                batch: [ {
                  event: e.data.event,
                  properties: e.data.properties,
                  type: 'track',
                  messageId: uuid(),
                  timestamp: now.toISOString(),
                  context: {
                    ip: '0.0.0.0',
                    page: {
                      path: '/',
                      referrer: '',
                      search: '',
                      title: '',
                      url: 'http://'
                    }
                  },
                  integrations: {},
                  userId: e.data.aid
                } ]
              };

          xhr.onreadystatechange = function() {
            if (xhr.readyState === 4) {
              postToParent({
                id: frameHash,
                message: 'xhr sent'
              });
              window.onDidReceiveMessage = null;
            }
          };

          xhr.open('POST', 'https://metrics.articulate.com/v1/import');
          xhr.setRequestHeader('Content-Type', 'application/json');
          xhr.send(JSON.stringify(data));
        }
      };

      if ('onmessage' in window) {
        window.addEventListener('message', onDidReceiveMessage, false);
      } else {
        // coming from flash, we will use older JS since we can expect some older IE versions
        var validProps = [
          'os', 'browser', 'playerVersion', 'playerType', 'lmsPresent', 'tinCanPresent',
          'aoSupport', 'publishSource', 'protocol', 'productChannel', 'cid', 'screenResolution',
          'pixelRatio'
        ];
        var aid,
            props = window.location.search.replace(/^\?/, '').split('&'),
            config = {};

        for (var i = 0, ii = props.length, currProp; i < ii; i++) {
          currProp = props[i].split('=');
          if (validProps.indexOf(currProp[0]) > -1 && currProp.length === 2) {
            config[currProp[0]] = currProp[1];
          } else if (currProp[0] === 'aid') {
            aid = currProp[1];
          }
        }

        window.onDidReceiveMessage({
          data: {
            id: frameHash,
            event: 'player_course_load',
            properties: config,
            aid: aid
          }
        })

      }
      /* jshint ignore:end */
      // jscs:enable
    </script>
  
<!--[if gte mso 9]><SharePoint:CTFieldRefs runat=server Prefix="mso:" FieldList="FileLeafRef,ProjName,Project_Phase,_dlc_DocId,_dlc_DocIdUrl,_dlc_DocIdPersistId,pd01c257034b4e86b1f58279a3bd54c6,TaxCatchAllLabel,fb3179c379644f499d7166d0c985669b,b9b43b809ea4445880dbf70bb9849525,f2ccc2d036544b63b99cbcec8aa9ae6a,g91c59fb10974fa1a03160ad8386f0f4,DLCPolicyLabelClientValue,DLCPolicyLabelLock,_dlc_Exempt,DLCPolicyLabelValue,MediaLengthInSeconds"><xml>
<mso:CustomDocumentProperties>
<mso:pd01c257034b4e86b1f58279a3bd54c6 msdt:dt="string">Unclassified|7fa379f4-4aba-4692-ab80-7d39d3a23cf4</mso:pd01c257034b4e86b1f58279a3bd54c6>
<mso:fb3179c379644f499d7166d0c985669b msdt:dt="string">FOUO|955eb6fc-b35a-4808-8aa5-31e514fa3f26</mso:fb3179c379644f499d7166d0c985669b>
<mso:TaxCatchAll msdt:dt="string">3;#Unclassified;#2;#FOUO</mso:TaxCatchAll>
<mso:Records_x0020_Class_x0020_Project msdt:dt="string">211</mso:Records_x0020_Class_x0020_Project>
<mso:ProjName msdt:dt="string">Procurement Improvement</mso:ProjName>
<mso:Project_Phase msdt:dt="string">Plan</mso:Project_Phase>
<mso:f2ccc2d036544b63b99cbcec8aa9ae6a msdt:dt="string">Program Strategy|a6651d8a-f3ed-41da-abaa-64fe320e523e</mso:f2ccc2d036544b63b99cbcec8aa9ae6a>
<mso:_dlc_DocId msdt:dt="string">DOCID297-542508410-6381</mso:_dlc_DocId>
<mso:_dlc_DocIdItemGuid msdt:dt="string">3730f808-cb0f-4cdb-b954-8757d7e6377b</mso:_dlc_DocIdItemGuid>
<mso:_dlc_DocIdUrl msdt:dt="string">https://delwpvicgovau.sharepoint.com/sites/ecm_297/_layouts/15/DocIdRedir.aspx?ID=DOCID297-542508410-6381, DOCID297-542508410-6381</mso:_dlc_DocIdUrl>
<mso:DLCPolicyLabelValue msdt:dt="string">Version 0.1</mso:DLCPolicyLabelValue>
</mso:CustomDocumentProperties>
</xml></SharePoint:CTFieldRefs><![endif]-->
</head>
  <body>
  </body>
  <script>
    postToParent({
      id: window.frameHash,
      message: 'loaded'
    });
  </script>
</html>
