Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007700;
	b=XCsyUV8ZeNQrWhCd4m6v91RVV6D3v1s34jLOAz4A2WZswQvQu7jA6X0GrOdj1j/HG3Jh
	 sTaK4nnbF1kw/4I2j4+MSCSjLMhldkA0ECYpD7cvJOsKdKJc6MIB2W5XLx+2JlpOjaEVQ
	 mPRy60B+ggn3RfMokhu/Q0oXtSkyHN80ZpKHI54hG8dnSsZ6IZQTcGtCXH4lZXbdijGhl
	 Wdt9bLIVFZ8TRIKC6n7gfTMCV4vfpaMjWtiYntKV4qWRSEXs8InzeZCLdObIU/Z33klr5
	 7UIiyV7x6sTU5V6qgaPpjbNfh5nvtUSRPAGowWXUjZXUGlXc6JRhMvpZHqpmH3crs9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
	b=OaDVUZwaoT59qm9O0Nwk2mBLAVbbRkOu76e8msG3adWxzlc0dzSnWpqiof9hR039ndKR
	 hpM7ti+rhqXp2slWaC5P9MkaVVZX8jo/QypaoTU1AI1fyLgWNm+3aUVDAl23eH8oHQfSp
	 N8+qZ6XChDkpvYG/SrZmkZrIzIWBYefDccLxN14+vt2ud+9oxGCkjNzlZxJA/aT07e0jK
	 Hi3y9RzFJ8uoEsojSEg8HLWz1bQ820MkgEOcKKcdaWmm50VoHu6SnZC7JrGECD+WoSxMJ
	 WKn9Y/KCNuLnFrcxKqLkefScQ7jqUd+Dh/fpeewLcgtGhcSZ+tYBAPXFQ5iD7v8zUQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAYpOvTq;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07267606A32D
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 16:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07267606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAYpOvTq
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso528746a12.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 08:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007697; x=1797612497; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
        b=KAYpOvTqCt/fNCLniH+hlYvRMg3W8b3dCXIqBRl74S3YuO6J94jftQ2gBmMlNajnC4
         CS0l0u0/gkkkoEzDaLzaJMDwtx0bsEc/zN5Gbot5apOm7B/oQ5BVW7bbWTjkLCSuIEra
         eZAjVBTxSD2ijVFK6Al/J7kA1GO23rtsATwpvCSrsf9HCrtM5zc+E67rtO038AAb9eYr
         opglfrmMoSZupBRPzgT9gXbQgGE7CCoVOE7shpZMqJBWV0VB8NWAKwSHMoriMcJN0Cb+
         v+JjHiXcBkMOvDzBLCmeP11tP/ZvWO+8a15yqU7BKt0DIKDlaIKKoMhRp/hhBCxyNf3K
         xsoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007697; x=1797612497;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
        b=Pq6OgbN1Qik/G5RgOiRDkL7gnBQz5NWsDSYccUI8EaZU8VqefgCMbMMIQ+z3Hj51WH
         PMWMIsK2s5BBueM4pLtL2AlrBBsT4XLtYbio/nujWczf5COuPNKsI99yv+gacGvDk6PA
         81QGxSQIpxHWkfr9R5PfVSgFSfIS+LsYVKHa5rLNx4kA7Imq/lbQDqBiol5mRsd5Yu8y
         nixXTGj4IPAFPNO9Fop7/sUplTBgcB1f72G56IRBI46MG4ovyjvjLtyed5EwEVKN2pbq
         Bt/co3dgrG/zF8p7WfZcBprqOQngk045eyvlfJw28Ul3ZLmpZOUBUWbi9jVz22H10s5V
         +jPQ==
X-Forwarded-Encrypted: i=1; AL+hErG6Iy5h1bk1VXEL3NRLjEGuqvuTMkWbziq1ANUoYgX5EwgITxTVWIZ/hfJrDOQt+QW8Ep/2jckelRSoZdJyBWpi@vger.kernel.org
X-Gm-Message-State: AB4q+uEFRWqO1mKCHUKlp7NJuv1MMekc5gAtgbkkbrns24nb3QLYe5ge
	rVt6+7FjJ5eAbKPQ3DuA2ugGOPYt9TggooQ/wbAtokp0OPY+qttf1iDH
X-Gm-Gg: AZFdTZeTsU5NbRWd6/t21N6k7mBfDIupyoeV2gjZN/O+CpD8oRc7Pt4IEYcF8jY5inM
	AWhGdHg2HXdHkvKvf7AuAgZepHWFW2BJGc6OKr4I6YBTfcmCo+on7ucqbQBfS+mfeuKYd7OwELy
	4gxpH3BAPn1Xyh2Y+p0gQhD4X+3DNRXsQDHcSPq4X8QDFx+E0JzOaWikVj7BuAt07QLc8JqT9Eg
	BPfIq0gF7KuonntKmnt+IJSOzM2GsjVUB8Iy0Aza929RKQtAjXIbgy8NLVzF3mYdj8vQpRLZki7
	+/q3utNtaI6Ji3/ywiWZoHNnlT6mcUcgutyVsELH+3vG9Fms13wXKv2GGfiYIjksSMNgwvzN5Os
	nKFAzuSn7m1Hd/UlfeEQMscRelEINwBVY1Rb+0aq8t/UIpQGhxbBFZyUNo+RzCwBD1EABvk+efV
	oFQRFQ59How5UOTPyCuiZFWoFqmYjAx8VAGdST1U0BUmqJUD5i+ONJAcHI07SSUrZQOj9fvlfoZ
	7p7sa6Ttgt7GAwOTc93L6biMZ0L2h8tnejJOJEZWqitCl9F9c1msLHXDy2fAgkWgh7V8/4rDO+t
	FhCouTGF4INGdSZrwCp/0BLuU8LfNwPH51Y+JH2S2jI=
X-Received: by 2002:a05:6402:a6ce:10b0:6bd:8508:1ce8 with SMTP id 4fb4d7f45d1cf-6c20088fc22mr1087329a12.14.1797007697581;
        Fri, 11 Dec 2026 08:48:17 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:17 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:02 +0200
Subject: [PATCH v4 5/7] dt-bindings: remoteproc: document SC7180 CDSP PAS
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-5-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Document the SC7180 CDSP Peripheral Authentication Service which is
fully compatible with the one found in SM6350.

Along with that, allow the compatibles to only contain SM6350 CDSP (or
ADSP) PAS so SC7180 CDSP can be matched by max items rule for interrupts
and power domains as well.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 .../bindings/remoteproc/qcom,sm6350-pas.yaml       | 24 ++++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
index 42e02c64347a..076906d5027c 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
@@ -15,10 +15,14 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,sm6350-adsp-pas
-      - qcom,sm6350-cdsp-pas
-      - qcom,sm6350-mpss-pas
+    oneOf:
+      - enum:
+          - qcom,sm6350-adsp-pas
+          - qcom,sm6350-cdsp-pas
+          - qcom,sm6350-mpss-pas
+      - items:
+          - const: qcom,sc7180-cdsp-pas
+          - const: qcom,sm6350-cdsp-pas
 
   reg:
     maxItems: 1
@@ -83,9 +87,10 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sm6350-adsp-pas
-            - qcom,sm6350-cdsp-pas
+          contains:
+            enum:
+              - qcom,sm6350-adsp-pas
+              - qcom,sm6350-cdsp-pas
     then:
       properties:
         interrupts:
@@ -118,8 +123,9 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sm6350-cdsp-pas
+          contains:
+            enum:
+              - qcom,sm6350-cdsp-pas
     then:
       properties:
         power-domains:

-- 
2.56.1

