Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845487;
	b=wHAu1ZIKPugfhvoE+xt3mxDFZV/ykYEO1+60yGXh5whiY+lti4fYi01F3GnW2mfyJZm+
	 wVyl1zL18GQoJVgHn85OrZrxRHgLZsEEXLEiKDpkYNPNo8+nR2NnVcMziE+Co43QA3aU5
	 OgtCMghtB5Qd31dZYSXt0ns1EG+qGYfi9FhKVi5vcPQhUZ0HqEQXriH8VD32TMX+KbiCO
	 wBK0PpnNu5RSJ6dQTo5l39fwjylj8q7EN9arYOfMTioP06P3Vw+i9X1PsyAApOPH9qagw
	 oxLgpakXF9mv87ZfH8WN21rLqWNvR9DMTIJLyv5T3wsYMTOE/c+hW5RMzoRcWEqoK1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845487;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1UcC2nmUXqptcBCcZtsibfRaJx6p/TCxrwODSpFkFEQ=;
	b=G80KrtBE383+Rdro/lwtlS2rVQceknC3RsVW1O5Cb2gI2X8mAa/c1mT65fiMAvOlbU9+
	 sHf9a+l5zbTIaupqc5H9lrPSBxfqeMdlrnZZopc8fj2dwwQ1VdfhhHjmxCv2CWKZGPwxp
	 VAKo4GYxJcSOlG+qU5fYN+bDLC7pfcsLknS3gkEfXq5VEZT7iRPHqeUIlbc5n7U27i9Gg
	 MA5+8nHq28ksz3xAcUP2gkV+AMSChcHqJKZWvCkCr9f9En3ZCpE9ejn4CG9l9wYul6b0E
	 0eKP1bb84qwcDY8jWKuaIjIk6Y2TEIdlBsBixtoV2WMNWRi/oniEeKl5ep702XhcH9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dY8RR3z6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.41
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011041.outbound.protection.outlook.com [52.101.70.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02464606A33C;
	Mon, 21 Dec 2026 09:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02464606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dY8RR3z6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CmLSbcMBwHfh4y8XtlcU/R7kz+JWSUjaaW8CZI1WG3zyTCYOjTHtnypRFcHX2Q1YyoWqL+aoOxw0+/iS7Fb4mLPdlEYuqRuci9htA/5T764NqHWm9Ujt9FQMDY8bg7kAHrtdP7iJnZG0nlza8KGnPwbsZhkXEZE4zXrteDnAr18Ns44C9kHqNTu3geD/KuAt3MknXaloS9V6iqTR5EBrBE7wLNSFToCEzseLkUlMMzf+LQYhnV8v60GEVUA6sKGdcS0jf6qsvaddcTvs1dC0oG/qto9njW5YLFcifNEEHnIbJ89zGtLKVoJsay5dcmnupiVcsN3uGS6Be4AwH/zJSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1UcC2nmUXqptcBCcZtsibfRaJx6p/TCxrwODSpFkFEQ=;
 b=QRj3Ssk6CruBbk72AUiZmKWV5rbzT5bFFAMyD6Yapmwz3ZYnev814xXcSjYS12w9ijQTVluyJMfCxVFvbaz3tkNjvMh9loOXikmar+kyt4BYwBMkl0BA+FSHiezHQeQf5tqQsx6VcLajX5qTa2G1TrkO3S8RsHBCr9Ggcnwaplc3YVLrdllH5OLY4lDr6LfIfhLc9IOod8ql/xCv4xPE6BMHPQ4+sa1grsy9WQvoUu+WylhucZ9NhNQRSezK9gKVINrTNYZALBQBHcrBeDy3EC5WqGwlg5TFRJ3+YkaD+E8kCipTFw5kujySLZ4yBY+Ou6qZrFmRd5I9hsfpCq1mHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1UcC2nmUXqptcBCcZtsibfRaJx6p/TCxrwODSpFkFEQ=;
 b=dY8RR3z6IJVkjETeJYNjBfys5sxNG/XsC4bMvYs54cMgNWJ0ZPaFkgZNAYBsykFL269wAAa8sl04tw93sVw5163O2yoeMHNvnppVUaaWeQ8n8TkduuaFdS001b1gmWg1Izh2hONFqCnV+A8rpx+R3c9P8nJ/PqRYhOiq8WWBFGdGlPctzlVJtTDFSKiHrHxMzA511D43RITnHWhSGT/57mkRMeZSXFRSWzenJSZPmIi1QDkjvYJyhWhWsNF8IauIPtNiTwzDQHD2jsNWeKblHeCw/vWfXnNApvZwh88nt+zxTdaqAtJ6kEdKh6Og5GunWNnO8+XcvZasQEui9+VwIw==
Received: from DU2PR04CA0206.eurprd04.prod.outlook.com (2603:10a6:10:28d::31)
 by DB9PR10MB5692.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:2ec::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:31:13 +0000
Received: from DU2PEPF00028D0A.eurprd03.prod.outlook.com
 (2603:10a6:10:28d:cafe::16) by DU2PR04CA0206.outlook.office365.com
 (2603:10a6:10:28d::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 09:31:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D0A.mail.protection.outlook.com (10.167.242.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:31:11 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:32:36 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:31:10 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Mon, 21 Dec 2026 10:30:58 +0100
Subject: [PATCH v25 1/6] dt-bindings: remoteproc: st,stm32-rproc: Add
 st,rproc-tee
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
Message-ID: <20261221-rproc_tee_v23-b4-v25-1-4d6ee8c549af@foss.st.com>
References: <20261221-rproc_tee_v23-b4-v25-0-4d6ee8c549af@foss.st.com>
In-Reply-To: <20261221-rproc_tee_v23-b4-v25-0-4d6ee8c549af@foss.st.com>
To: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>,
	"Sumit Garg" <sumit.garg@kernel.org>
CC: <linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
X-Mailer: b4 0.13.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D0A:EE_|DB9PR10MB5692:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c901fae-5dd6-4059-2725-08df5f4526a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|6133799003|261009223027099003|3023799007|13003099007|921020|22082099003|18002099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nApl+lpjhhIURo2YgzCE3yuzUCZsfh9CQbelkF7zK02Gm0HX/zQ4o6SgjNzmbnMjbK3R2XDwJGr347YdHszg+7fKEMzDzrkiDajMxOMeOz1i5OqdvsXRTqeMWpsI/q552hOgNYzqxMeSN1pvmctJXcnyPF3p5nO7IKteTBFqFUqMKOIKi7I/cJrmOlrT6OUor4LootiThi/JE0oXxuu+wey0ysI6UC9GSQ5Xfy06GB80DgIaZU3eoh/Y4/qoj/O0iAYeDIv+IXg4JXwz9vAhy5ictYHASqOJAioEdcvElh52vHN6ys478Ft4+Psx/Z5fiJMDSsrfJ9gv9/iMms6dSGIIy5QgH1Cj1uybGQwx/Mg19Ek4TWGuInTEZXc37ktYV2G/ALkDbiE1jVzR3um6ulnp+NJLQYZqkZHqGMSuG90w0enuAE0DoA1SED4wg2rM6EdUW/tkd13KDOWnSKvcs2QUrQIAAFI8DcJxOz14HaHUOkTNocj8u2lshX3gs4Ed5UVH2SNqq1T96BQK/GGxe27NW6UDxwM7+t+PdfaqNLE4NG4BjmYYL00ulxkyL2JjYIumPHgZJIvxJrJ9gDH/Jt0UWHBDzK4G5CSbXjBwiVM5UXf26Gv6AF0NP9cGr1H/nnbOVsSn+Xis7VLo63vqVZXgS2CHOOYVQw0szAnAvPrxhbCx1BTwWf+7YJxCUqVDUqrqmfyV4oUnub8xkODSag==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(3023799007)(13003099007)(921020)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	c+Td7qKG600QwUq29WDG02re41+IsUWsC+lYWoF7MkBX3rdNl2Bh7zaPU0MDO1weeQkdQVFIzaGlMc6Ks6ESc8oVdtHkj74JO64QQh4cnBQvSKx1XtVvO32hETXnBMSReWUzEoyI6kLa5RO0sQvLyQI9Krw7KD0acZmSCvXxY/xYJzC7qs53xxzaFHXBrOW3Ixn3M2tuiACJ5RA6TzfK0sp5sOHaPAr4GGgR4zC3GIsH87pZy9sTcInjIvIMkbXStDoVjsarubxuMy/VjRET7L5VTKPJHUbrIl25yEpHCrD7M0JkuFbF5yfHJf9YIKU7e2d9p/ActW3SahInQZ46xe59WpIDjq6QtNW3D0g92cuHWH8D9U6gqaC6rOQFaJD3/2sroqp4pCkDec52G4d7rMgD04kl6bsdyVmPahgQHdncMsVzG4fLOQCXtvfOPKEX
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:31:11.4642
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c901fae-5dd6-4059-2725-08df5f4526a8
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D0A.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5692

An STM32 remote processor can be controlled in two ways, depending on
how the secure firmware partitions the system:
- by the non-secure world, which loads the firmware and drives the MCU
  reset and hold-boot controls directly (existing binding);
- by the secure firmware (OP-TEE), which authenticates and loads the
  firmware and owns the MCU reset and hold-boot controls. These are then
  not accessible from the non-secure world.

This ownership is defined per remote processor by the secure firmware
configuration: the same STM32MP15 can run either configuration depending
on the secure services.

Add st,rproc-tee, a reference to the OP-TEE node plus the identifier of
the remote processor in the secure firmware. When it is present, resets,
hold boot and the TrustZone syscon must not be described.
Existing DTS without st,rproc-tee are unaffected: resets stays required
for them.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---
Changes in v23:
- st,rproc-tee now references the linaro,optee-tz node instead of a
  dedicated TA node; remoteproc-tee.yaml (v22 1/7) is dropped.
- Rework st,rproc-tee description to describe the secure firmware
  ownership.
- Forbid st,syscfg-tz when st,rproc-tee is present.
- Example: drop the firmware node and optional syscon properties, use
  4-space indentation.
- v22: https://lore.kernel.org/all/20260414152904.1679724-3-arnaud.pouliquen@foss.st.com/

Changes in v22:
- New patch: the st,stm32mp1-m4-tee compatible (v21) is replaced by the
  st,rproc-tee property referencing the OP-TEE remoteproc service.
---
 .../bindings/remoteproc/st,stm32-rproc.yaml        | 50 ++++++++++++++++++----
 1 file changed, 41 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/st,stm32-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/st,stm32-rproc.yaml
index 843679c557e7..0fae14952ddb 100644
--- a/Documentation/devicetree/bindings/remoteproc/st,stm32-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/st,stm32-rproc.yaml
@@ -143,24 +143,48 @@ properties:
     maxItems: 1
     description: Default name of the remote processor firmware.
 
+  st,rproc-tee:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      Present when the remote processor lifecycle (firmware authentication
+      and loading, start/stop, reset and hold boot) is owned by the secure
+      firmware. Absent when the non-secure world controls the remote processor
+      directly.
+    items:
+      - items:
+          - description: phandle to the OP-TEE firmware node
+          - description: remote processor identifier assigned by the secure
+              firmware
+
 required:
   - compatible
   - reg
-  - resets
 
 allOf:
   - if:
-      properties:
-        reset-names:
-          not:
-            contains:
-              const: hold_boot
-    then:
       required:
-        - st,syscfg-holdboot
-    else:
+        - st,rproc-tee
+    then:
       properties:
+        resets: false
+        reset-names: false
         st,syscfg-holdboot: false
+        st,syscfg-tz: false
+    else:
+      required:
+        - resets
+      if:
+        properties:
+          reset-names:
+            not:
+              contains:
+                const: hold_boot
+      then:
+        required:
+          - st,syscfg-holdboot
+      else:
+        properties:
+          st,syscfg-holdboot: false
 
 additionalProperties: false
 
@@ -192,5 +216,13 @@ examples:
       st,syscfg-rsc-tbl = <&tamp 0x144 0xFFFFFFFF>;
       st,syscfg-m4-state = <&tamp 0x148 0xFFFFFFFF>;
     };
+  - |
+    m4@10000000 {
+        compatible = "st,stm32mp1-m4";
+        reg = <0x10000000 0x40000>,
+              <0x30000000 0x40000>,
+              <0x38000000 0x10000>;
+        st,rproc-tee = <&optee 0>;
+    };
 
 ...

-- 
2.43.0

