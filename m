Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854072;
	b=cAwhQnnDR7mfvEy0e+B81SA2fAj3uxPZpA/mdylszk+tLa+3cAUrqHtlAhQ0l4haU5gn
	 kaHzAGptp00WGhKtKrfROXcQ0OTvgUuAN192Ee3HU9YZtYE/Jq2WVbAGHL8EH5joJ7akZ
	 5W2C1zITW6ZQkHAJLtlbw1y+I0JuyLADVYHJBCk+EhoZRJ5jul2UCygwcK/XPQWiGYwWM
	 gU6pfi2HDXmREpNk/5TLdlyUPfEE7FjUOzkZeYXWf2tZc80E3bbqJJltkuc9k2T21lThp
	 RmoUH3f6IwtUID+5CdTrYMKjPetrnHU2px71Xj5eSch5S1zfS+h8yED1jdF1BjEer6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
	b=MymEgKjTi5lY/bLoCTuxG0DvnUFfByiPMb15LMc3Asvs7Mkug0sDndxKHdwCAApjdHUQ
	 ancrE3Y18dWGBmcTAYG2pc69cs0ztfTE/tARYmVPxgShxeTiQkVSRWCwi9rPkps0RjqmW
	 uqCGoU+afZ6/tF9VGqqz51eW5Rm76AZ0M6B+haXb77ULqhPsxX2EUPZHGAAU70dCI9myA
	 hGCsd7LLaEzlWUReZpylllc6013o+sU8wfI4VSoEaNGtBaTYwG5Lqr8hn8ZnkjWSIWrsw
	 ixLM5F9dy7bjfE5QP/MmuVvY/hnWu8nTDtgGCm0SLqI+L9bscs+It8WSjfeDcQgXakw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OH0/pTqV";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1F3606A339
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 22:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F1F3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OH0/pTqV
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c521de65d01so223326166b.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 14:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854070; x=1797458870; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
        b=OH0/pTqV9vLq23GRHvQoS/kBauwiGtaXWVDlJ735CqmVF+TLlatGYOk5sPvzgFRm3N
         udBJT5FRJ/I9YsNaEtD9SBFbEoIM3sr7W5lQ8KMSk/0r/LRQlDyLmsH+xhCivSxcf3oX
         RIK9sKggdDRGQRYef9NG2axfTwhleLBu4t6BDtbHG/AZGgrqXfVldwBBkdwjMbE35dun
         Ak78UGoR8zHgioFFZk1RY1nnzY6ewABlBeFLnMPiiSS4seYosn/Mww5GutHW0B2TZrcP
         F6H+kpzdBmT05VbrzSXsCHZjP28/QwjbNquZqPJ2fWpuHrVjiK1Df3X1O3hRh6hgy5pu
         IirA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854070; x=1797458870;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
        b=UPy+/rMF0ZBlPu/OsCkKw+0gZ16/sM3OftAhLfyJldtLH2Ro7xzJMNl9UAYsoNhPAr
         JmOlZnVljAoHCAiC/aZxmXoNHwW6wuLqkt662fGz14CGyCWH9lNhRBdcSDWNW8kT0zkj
         fuCp0BFWCuoqBe5OHuXT9/j4h2ZQQ1pmjcsnRdTfIMJLXX0gvIatz3lCndybtB7G573A
         e18A0KOGluzXZujUZkyMU8/0THVVSsCODGlElm0ZBtC5DmApJpkZzWnDT+tj3HLa/IHV
         Oj6bX/A8OwKc6J99nHgHAvClYkXNZ5IBVOUKo1+1gSdLIBsP5ey4Bu6Z5LUvt1ltDPfi
         60pw==
X-Forwarded-Encrypted: i=1; AL+hErGagKvuEAVLUBYLM2OK0zM8QEiw6/YGAOVJ7+ODiY5F5UK27eKlhVel6Qo/BTu/RUl17ixrDUJyNTari5Phg1Cp@vger.kernel.org
X-Gm-Message-State: AB4q+uFes3014EPSaHSdHxgutJeyiT06fLSmyyrJNVslfOyvhlpSttxP
	styAOY5LS2GwXf9kDZP8AXBxN6GFMxLpd5dSGBfb4XlGnzm/M3Cbcv/0
X-Gm-Gg: AZFdTZdyc3wPVFFugH/NuTgPPDGGNDEcsf7m9nZrTo/be9WBN/zj2y9lyMp28MJGAWO
	ZXxFyjbufpnwZp/GuGsm2PBbJnS8TgWJ7/JDAUOcdY6OrXH+3phyQmOMSC1QFsHe+AVfSHsVoop
	oHlWLb+jEizcjUF4+ktO1l1XwCxAWjeSt1eHDUnU/dwibt4dbg049j106JP4CMJEtpx7t2CzCcB
	UnlnD3BIc8i+SMb0vpzcKYuLafq5q1YdHIVKPdHsRbSgxtnjSHVQrWF+VrUZzadSXXKdd3JAmM1
	T0m8XQ23mvCIc0X/l1K9eldxzRFroP5L5JidxKpUJb9IYKfbA+QAKH34HeJcH8nukxx2ncbpRmC
	3rH3oEJorbwVDYispw6Wtk6E9PqV5exwQwgpNp/3el2pbi7pkIIR7h9k/o6wBbLOKT6PCIQ1TDY
	88osuEZByCRIsUBbpMKFMpf62l3AtHrZwOGBzTummgyEOeOjM6PsNMafJ5GkdHsxOyNhlHURtAz
	SRvTeXC6+tv21IW/T5JGWHNgpN6cvQUi58cL4DYfRcKmNDSBY9JXo/3zrWemVUS27c/w70e2ulx
	v/z06HU5erCrNBR8kqB8z2FFTaCHIL+Z++XcDoOHKkGcsmNRFFnVbTSAPzPCQspq
X-Received: by 2002:a17:907:d504:b0:c46:ca2b:84bd with SMTP id a640c23a62f3a-c55965bfa8fmr294550566b.30.1796854070364;
        Wed, 09 Dec 2026 14:07:50 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:50 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:40 +0200
Subject: [PATCH v3 5/7] dt-bindings: remoteproc: document SC7180 CDSP PAS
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-5-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Document the SC7180 CDSP Peripheral Authentication Service which is
fully compatible with the one found in SM6350.

Along with that, allow the compatibles to only contain SM6350 CDSP (or
ADSP) PAS so SC7180 CDSP can be matched by max items rule for interrupts
as well.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 .../bindings/remoteproc/qcom,sm6350-pas.yaml          | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
index 42e02c64347a..63d55274006b 100644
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

-- 
2.56.1

