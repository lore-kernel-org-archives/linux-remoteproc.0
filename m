Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997128;
	b=jM9e6v60LSbo9jsaO0oiW5RhFj76FHfdmaKu2edHLc8A00RQATnJuFJCHjk5VXcyt3+e
	 o5yhHYpvbdlbpIAtiafzLckxjMpGzlIbHZgyd7hYyK0J+rJqyXAk0S9OS92qLKPU4PWnA
	 BCixv6hV+26BwgPWDlTwAEbdchtrhDqJ8FlSOTfDe0beAeWm2bYnx7pFRE6GbC41J8XKo
	 GZwIqcGVfH6r9QxpCm/me6qFfzqQJQwyL6VEO5Q+Muhn2QVVc4z6fqDWUno3OMqxBIIGV
	 6woE6fSesoOuz5c9lfhmP9Zyk65SWzZfXv6kGRYyNIx2JxEWQYP8hOGZt9vvcNzkf9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997128;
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
	b=QqH/UGBhp9qQFCrstoCR5Hfz0maYp3K7dNw6iQq0R9/qwbWh3IXY41iQfhONBvXcngj7
	 YN74lzrl2IdAhDtqJ1uouGbguLYoZvMaRwpppATGxBUVtfV0ZnD7xEBeVe+UreEVpf4T7
	 36X/CV3YjsAwfiwHyropQvF/FlZXpKPMNgbl52P0PUKLueAhhRd1qT8wXXVUqWFqKW4lA
	 u6Re704F8gP21NqoKibvVnVHPu9urpSx+g513fM5zJbr6qn4qSUKn9lBq0M6sLZ+9tlwX
	 /iihY6kw7GDxw7rj6b+huHFRWBj88o9w2zc+BXGwKt9S74+TI93Fg4cGzDe6IgSzvmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=JQSidGmA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.24
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013024.outbound.protection.outlook.com [40.107.159.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD4A606A329;
	Fri, 11 Dec 2026 13:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD4A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=JQSidGmA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XnABy6zRibSvs5NoHUd87p7mvgqIpFacXS1d7HP1/tb6o281LkCHg2+ZFYUWVzQxAk0lE+FoUr5Xxom9LYQkTlZrvMmQ66kznFCDREwx0Xkgy5IvKhFiVmRsF/7Q2X9pQJ8ArgfDHcAaYiQJvKYsBCluZ6uzi1Q5e6RIK2wlFwXvG+VmpFkZeBjMD5Q16ysPOiXzkEmJ/rfSJ2KspdDVFavow7mBUHigGKhOIXtzApNCax86u22YPsc9twIBEPCNELEdG7tl+ocOfiZkGrtydZ7EuDkHVL0/mWoLf79NntMbErUQAPgI7jp9AFopufJ4CGImJDSQsYzJyRpz6RZuQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1UcC2nmUXqptcBCcZtsibfRaJx6p/TCxrwODSpFkFEQ=;
 b=MeVz0v4Oca5KeO3Uix4UjjUJy370xlf5GRHv06sU+6wfeNlL/nYlo60I8+g4xVigEG0Z9awYofjHULYzParxr2l5+mwI8PPtIg+Wqfch1ICcqNxi++ygaoezm06zN0oqNP11FfQaXUjbG9vWO6NAV5oIiUCGiN3BLBMdUQRnHvQHnEpU8iEe5yYZVaHdlo+IYpVMTkhzq9dPDb8OVuiilSoWyvSGgd0VquJux64HQFccQV4d81OJmok/VcfERrJavUq+S4IETkmsIvjNJynh05htpg/bB0YxH3e3V8fzyU6twfEI4WdyJjtXlHV5KyGu2n2swJM1UZ3Dfp3aLWipHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1UcC2nmUXqptcBCcZtsibfRaJx6p/TCxrwODSpFkFEQ=;
 b=JQSidGmAa74QtWN3bKEvCnh1iKOHfD+KpGOqyKsrXtD006IHl83x3pkCVbWEyEIUh10Ijtrb1paevV8lZxeFEsPDhtz6g1gxNgGwXborek6Ghc+hBi4n1v+Usji+5H+w7Ixk1+7vznosQ8cBUqk2K8MGpavM2oVaIMDIEEqryHlcqZ0FnB1KPFXAvyDnqPdQMkIW+CxoaLtv+uoijPtetYHqENK/KSfmtV8mZvoUPL9L4F0NQUHKEwSqESlBtBdqTV9QxgMbDay4K7KeUkUZcbKU4Q5r9Y1UjZpGKdqVhoknP9u8gWVzD4FJAHZ8nIq+7kPyf1saHgAP3/376zo4fg==
Received: from DUZPR01CA0140.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::23) by AS8PR10MB6922.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:57d::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:52:02 +0000
Received: from DU2PEPF00028D0B.eurprd03.prod.outlook.com
 (2603:10a6:10:4bd:cafe::74) by DUZPR01CA0140.outlook.office365.com
 (2603:10a6:10:4bd::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 13:52:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D0B.mail.protection.outlook.com (10.167.242.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:52:02 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:53:13 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:52:01 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Fri, 11 Dec 2026 14:51:51 +0100
Subject: [PATCH v24 1/6] dt-bindings: remoteproc: st,stm32-rproc: Add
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
Message-ID: <20261211-rproc_tee_v23-b4-v24-1-d447103b16aa@foss.st.com>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
To: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Fabien Dessenne
	<fabien.dessenne@foss.st.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>
CC: <linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D0B:EE_|AS8PR10MB6922:EE_
X-MS-Office365-Filtering-Correlation-Id: 19628778-6f1f-4a90-39e9-08df578def30
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|18002099003|22082099003|921020|10067099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261022075727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	lVEpS33HaRPpbPnX7OXixcWYF07/ZG0ak2/D19wPuf5SulyH3h9Zh/4/xU5LeppRH0ND6qTYnMpXQAlk5+y4vjRR8bvkM0+6/45426NMt6G22FCFRs3Jv4ZCM2vGvdtdaENfChg+LVwi/kshbttHC0cU3RjF/0+kY7dRPEH8RQcwsPPSsq35ccvbWx6ejgCGF5Q7ApfDSQiXRTgNQgHTJVccXMSNFMxIU5uSWnnREZjnybnaeV1XhCRABkc5zv/h2P76lrsnMTHXgA7u8zvbqGjORlqO8WLYCiCvxW71sSFooHt/eYrJReMG9UYw1N2A8Zl0IGMZfocW88RwRcjZcokSQvV7svihbuz0p/Fz+SrV65eRsxHEVu2InSPiUv1TXcyUsvbT5ZYwId0fAeyLUFwKP0yYW5djLtpAjMZ4hFxrsrfA9PJcRAQLdLL8lItKoQHxWkp+2gvsk2FGtNgg+UPct64iwmuxyPAGpZG3aOnUGzIPGD+HR4GdXHw4GPUrg3K78nDVY36AANZF9NvT9X935S/8YURWYEC+HLjzL9JvRtg7anqNF/LWI350TqEY/D5NqHZAcjrOkNM9ANenacGouVEUGoejsrbD5uu2lKCjflewcRxwYri+ivrqRmQiKP+WCi32s3BeLEYJXzn6m+HNUeDszadXnvjeQlq1pdgdv1PNSKf1P4jqSNQhuUWg+/iaFSAnhQc5auwOtmit1Q==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	z3X4UCuPnjcPhP+y6s9L/iWRBNcyiwuSMoBCjX+LZAcT9XhMa/nx0fLbMFMZkGmiU/06SkAd79DTo8klzDxAKXZnrQJXtRh/ZDgjKC+Al8W0q+uHpWofUh2c3BYiDlCiG+wgZheNtHgC2zzZYyI6A71EDVss083mDh4Sjz4U98vn8GZDapWiZzTlByLAf4JoJFXrRw/OFN0+AqysdXJuSIHwAeFZs39zrQT6YUNalNRcCSYv9CVJTVERqA6SoGhQezotjFCNPgaii63aLHHClZjkiQinvI/ETS8iB/wYq0RVHmOrw856w8sdZGygjzYHVnBUX4wtG0o9YmxFsVO4pLCDtBq7/IhrogeugWpJZ+vTHu8X7JrNaBJnfgpskEOYyt4c/fJL+TN7m6aChSwhKAHZF6gxJkEGeHCzNGtv/pW/8KDDVup6xJQEpH/ENw5W
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:52:02.3605
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 19628778-6f1f-4a90-39e9-08df578def30
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D0B.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6922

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

