Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273990;
	b=FzeI2Jfp9DflE2wz3guZ4XE3JPTj/q1DoYYX3DYG6fDeATH83eUkiFC3Ps+5xs8t3FXe
	 6wJ3TPuDcCva/Qmi18Qzx++J/V+7FJmg59rBEFmP513Tc86n32jbXOo2KJ3y9UEm60T+y
	 9RAW/LCr2S4O+xp0eZ0wRfFsZJ61hyuzCpANPkgqGoaiRCB1nOZeUi6/GJL6iq9024ywr
	 wVZ3HP6TA876iIstkLe9TRcytnvtF1i3or3RMIpKZiBamjZVakKGZi9CuHAIVJ3fbviMG
	 MmKE8xNYfz5TOD171BoenoHdIuaUiVv5izE+3v0ZF2TR/NTxeRjeIAXqoDusEOdq9pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273990;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=c51sIjCfHrOfPwMy2RXLrCdzpPcKOJ11H26DJ7nl0+k=;
	b=pjZUd/9ciI4f5SP3ygtI5/eUNamip6pNwcEal7Aus+wZ2vP4rdHP58ViNVu54NDvC3ri
	 +0l1R+3oXjsJzYIVSTzZxqR3219bFALYd4nyZeuWmxZYYRc2c0UkQU/4uHyL6vK29zXIs
	 ERFcgx6LE/7sjsxvliVw1F414Km2mBp1DyPUYMMMexslW/Ko5BDhDP+sTORoqoJGe5wQ4
	 m6E5mnYbNPBdiEYYP+5unIIG14LcKYfRplJ+adiqG9TA7ohCBReSt6mE4VQmWsqi8cFTR
	 tHWrZ9ZqqlTC67sRapVQCvnuKXsr96dVeYvUm3f6ZzGg+olideV0vlxCMgNN1C/H3aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=BQnAMTXL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4925606A324;
	Mon, 14 Dec 2026 18:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4925606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=BQnAMTXL
ARC-Seal: i=1; a=rsa-sha256; t=1797273973; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Sq+oCnriqR3mzaoiTEjWCa+82nz0d6hdiZGJSWsoEimwCrXBP+4atTBKMPH0Nc7/ctwkN+GzSiw9943UJeWpK5zhmlrgCAsKO/t88zf8BWbnG/SWnscFWu9VbHYy4kXWKiSlVyIyKNsLf9QCCuFWQs3i9+Q7bKOocGCXEDczDxs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797273973; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=c51sIjCfHrOfPwMy2RXLrCdzpPcKOJ11H26DJ7nl0+k=; 
	b=ZjaHVxPh7Hy9EWI33CyzrabdicHvRQIXJnNlKFOhaboXYpsWTQ5J3ZOFOJxhyoWg1Y0ntfYiO+ldWLi5UKjsVhnsPMA8Ale8+d06xPIkJ0x3dUB5fYIOO0ppSe+DngBYhN0nZ7fHC1eU41VfzcjwX4H3NBEn4Sqr5O4G8Yhzop8=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=BQnAMTXLXOUgqmcvd9kxTKaWD+C03FWQOYtjQ97jyYHCjeZ/7bm9S4CA64rvz5EtjCra8Adbhs+rTF50l/k1zcyjJcoypKNGsvaxhMjIRaM+57U3ZRUldqKA/L1Zd0F35wrRd2m1tb30m10QEXjObGRehjwzpcZbVBiQYScgGXc=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=c51sIjCfHrOfPwMy2RXLrCdzpPcKOJ11H26DJ7nl0+k=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797273971641566.8064835009906;
	Tue, 15 Dec 2026 00:16:11 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 18:45:42 +0000
Subject: [PATCH v2 2/3] dt-bindings: remoteproc: qcom,milos-pas: Add Camano
 CDSP, MPSS and WPSS
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-camano-remoteproc-v2-2-a04dc8dc8d0f@inferno0230.in>
References: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
In-Reply-To: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Luca Weiss <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the CDSP, MPSS and WPSS Peripheral Authentication Services on
the Qualcomm Camano SoC.

The MPSS and WPSS are fully compatible with the ones on Milos, so use
those as fallback. The CDSP uses the MXC power domain instead of MX, so it
gets its own compatible.

Switch the allOf blocks from enum: to contains: so the constraints also
apply to the fallback form.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 .../bindings/remoteproc/qcom,milos-pas.yaml        | 57 +++++++++++++++++-----
 1 file changed, 44 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,milos-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,milos-pas.yaml
index b24e6f6eaf37..fef9fde53dea 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,milos-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,milos-pas.yaml
@@ -15,11 +15,21 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,milos-adsp-pas
-      - qcom,milos-cdsp-pas
-      - qcom,milos-mpss-pas
-      - qcom,milos-wpss-pas
+    oneOf:
+      - enum:
+          - qcom,camano-cdsp-pas
+          - qcom,milos-adsp-pas
+          - qcom,milos-cdsp-pas
+          - qcom,milos-mpss-pas
+          - qcom,milos-wpss-pas
+      - items:
+          - enum:
+              - qcom,camano-mpss-pas
+          - const: qcom,milos-mpss-pas
+      - items:
+          - enum:
+              - qcom,camano-wpss-pas
+          - const: qcom,milos-wpss-pas
 
   reg:
     maxItems: 1
@@ -86,9 +96,11 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,milos-adsp-pas
-            - qcom,milos-cdsp-pas
+          contains:
+            enum:
+              - qcom,camano-cdsp-pas
+              - qcom,milos-adsp-pas
+              - qcom,milos-cdsp-pas
     then:
       properties:
         memory-region:
@@ -122,9 +134,10 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,milos-cdsp-pas
-            - qcom,milos-wpss-pas
+          contains:
+            enum:
+              - qcom,milos-cdsp-pas
+              - qcom,milos-wpss-pas
     then:
       properties:
         power-domains:
@@ -139,8 +152,26 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,milos-mpss-pas
+          contains:
+            enum:
+              - qcom,camano-cdsp-pas
+    then:
+      properties:
+        power-domains:
+          items:
+            - description: CX power domain
+            - description: MXC power domain
+        power-domain-names:
+          items:
+            - const: cx
+            - const: mxc
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,milos-mpss-pas
     then:
       properties:
         power-domains:

-- 
2.56.1

