Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845476;
	b=ZDQHueIDDWqSHV8C3Cq6cnlePtLiZFuTUDy6dU+dLWafW2iGIooZ3Uj+GOX+Ay1xWTLh
	 eyg5ItsKUis7V8InnS5w/2UwF4MA+wUD2YxjWfgfbYIAkMmmR3FZY2Pi1NZOReQEt6nU4
	 jSWjuMHnBMdw0/LWv6/aiHPVbdq7rY1P9ILllokbv8jZHBaDNtpTS7B/EeNWFNrGT9mxR
	 HIV8pPhZISVP/Z6OG56zCuPCKcmecFdE/ZSr8j9stgzeXyf9WZdVD4PkHa3U3EW3ePvrl
	 mEm+GzzEmg2mvuxtVvp0aOhjakRZ0dUzrFKVeRm6mJQp3f0SQqxvRksx7j9lkmarPFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845476;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=SJBJaLOSPN6hrCo0iaQFLhs3biFzy6l+rfW7IpWupT8=;
	b=xBCQPzu1CYhPO91Sx57t4orBMle2MHxPTzIGNWG9vckjP/7k+4jPz/QCxR/fOqnq/1wp
	 FkE94d6JhFKid78kyTGmXYhgESOm387snYiwx1DbYikouxTIbgvL/3MsM5lDqGXez0QEi
	 Um9eYn4sxj3Z/yRsM7a2adYHM+PQG+ub+mjE1zOrNBNItME+1VcqUQ+/YYVJTQW7q6lGD
	 E79brDVrWLoMkOHY8YyDEtfi5VUDGc1X6GI1d2CgZxnlELRfYOpU4UDG6gLUEpnuA7R/7
	 t2Nnhj1uL5P88m2yghpOaw/hFUYJnpJvXKLjIz8+3I1xNXREDOIwBwOVf22KpZfL2fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=k2C8m+GP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.45
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011045.outbound.protection.outlook.com [52.101.70.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9F6606A31A;
	Mon, 21 Dec 2026 09:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=k2C8m+GP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g+uvzOXFhMvp+qLNGh6gqoXRTtzq/bZRZuc/pUDJYxZ35eyH0JDv9k/7/ba8WB/+vucnaa5a0ThnQdVGOWXPzVAzTbDjh6onT3YtTOcM1pSMdUb1uvfK8dgxOBjcfKpdD+kpMHaofSKGeQHe4SjhS6Z+7DfR6pNuPxROIG4QZBT4s/nKfSW9mzyAMWyd4hwyKCeG2wWQcv6v5wQMJH1sQoZ93m30chSAXnT3IKF8/zFVE/K0PxkZtwclqkiiEWg9ckifP7Awqh8AmpclaXZsJsYCA+c/PN1Hbx1q6DOZGVQ8fAFBTJuQBuYAuJNWJJqZKhd3YbeBPnO93eSyJ3dNig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SJBJaLOSPN6hrCo0iaQFLhs3biFzy6l+rfW7IpWupT8=;
 b=K7ZBxodO0gnRZZXET2dnK2O2mP2wtcjyjNN7KAsMgCZKjm4QHa7MNAGRWHvdnG7hr278Eb29Z5sE0kBj829nMLJPK0vic+xW4ogHM5woB0Kb3EWMIeRLTpI4hThpnXSk646k/eCV9HDmuWwBrc/tyljGQg193nFd6HqkbH1n8a93wKz1FvYs3Q8c87Ah+0RHEf0QCBVEaEgS909GJtk4ThTaCfNtChqEgXn7Ndeaxa/BGxj3OBI04JPBHFy5sE2513PgvmrLv5tLnO9TXOPdbf4z0g1cG0YUmAdGy+LgSwkETN4sjFv3jEsalsrkhFDiUSiDvfdFJwWXrM0RSdd++w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SJBJaLOSPN6hrCo0iaQFLhs3biFzy6l+rfW7IpWupT8=;
 b=k2C8m+GP0MBNRuwXgbzhTod5pBbrrXG58D8u7xm7wCgkvbjaQ3z1nxF/+QxotPcOItZikmcl6shL6byTo1DwjLHiySNgwISmsN14oludyEK5Nnh+KnBxH0Y6WQTzf9e7S7QOF1WQV4Nm8DLG+vLExT+0rw8uHqiISc/FPLK+OqKAWGe4pwtQ8myw5PzdnHPDtqczmYcIJ8dtKd8YXP5kJmWbRV9wCWQQiCigB+kY/HAljSymOx9S+xpiLbDNewK57oHUR3pcYQNsDFzM6m3pP080/GtuuKmyIm7dBBQpW1SpinXaxv67WjoHPkGFaonV2akfzUG2fEwQQguw/sG/Ow==
Received: from AS9PR04CA0126.eurprd04.prod.outlook.com (2603:10a6:20b:531::8)
 by GV1PR10MB055708.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:3bf::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:31:11 +0000
Received: from AMS1EPF0000009A.eurprd02.prod.outlook.com
 (2603:10a6:20b:531:cafe::77) by AS9PR04CA0126.outlook.office365.com
 (2603:10a6:20b:531::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 09:31:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF0000009A.mail.protection.outlook.com (10.167.242.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:31:11 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:32:47 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:31:10 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Subject: [PATCH v25 0/6] Introduction of a remoteproc tee to load signed
 firmware
Date: Mon, 21 Dec 2026 10:30:57 +0100
Message-ID: <20261221-rproc_tee_v23-b4-v25-0-4d6ee8c549af@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIANHxKGsC/33NwQqDMAwG4FeRnldpa3Syk+8xhqQ1zh5mpRXZE
 N990dMGY5eE/PB/WUWi6CmJS7aKSItPPox8mPKUCTfgeCfpOw6EUabSPGScYnDtTNQuppAWZE3
 QIypEU2vBtSlS75+Heb3xPfg0h/g6XnBlj/9o+1LSoqupqMiCKps+pJSnOXfhIXZwMfCBaP0LA
 UY6gLNWhdUV4jeybdsbe63tPPoAAAA=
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
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009A:EE_|GV1PR10MB055708:EE_
X-MS-Office365-Filtering-Correlation-Id: c91c7f35-d473-467b-1b06-08df5f452685
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|1800799024|23010399003|36860700016|5023799004|11063799006|261009223327099003|261009221727099003|261009223027099003|261009221227099003|261009220027099003|7136999003|6133799003|261021123027099003|261021135927099003|261021121427099003|921020|18002099003|261102123227099003|56012099006|261022105027099003|261022075727099003|261022115727099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	QMXY4v+6YugM65qPqhhIvlY2fybM1yAWFiWbX48HAMq0KtxH4Jkqj+sZlkgJmuk1NyENjGNPsfS9L5FvcadAYlGehsxwDKUFGtjt0W0zv6QcilG6pBrT3/Yj5rjjbEu02zqPfH5Xg29VKCsdK+Khxog5qXqojuMd59uNwHeFc0pGrWb7O6Zv2d1FFzviuNbrICQcTLURlBa3VKKNm1nu1z0CL3f3v7JOKlk1Ve7XVRxY36wuPO1BYv+FxKvck+APPA9dpVeoHVIcpLu3WZUpeOyOiAjbFiBybpjjhBTK4nWlyEfrz3VeOGVgDJZIzqvWmY6W7iwZndM4gHqEWiNRjANBRfe33mO7FkfE8L3TcoOEBGlQug3Y0+tjGiQqSsEIR3mXEs38OkoeEhVrwA2Hlk/3gBFt1JZEf54EyXUat1jTmEcUzXye/9wZwvvixPh+Pqjd78IG9VeU1XPLVFsQtxinBItM6rDUH+yATUSXrUK7KUcVX8nhnmm43Uf7Q4DzXnNhXhAfJjc8QlFUGfuS3QdVorxuDMAQOavizCxz+Unz9GCZRu7mswRccVvsC/jIZAY1d6bHYyU6Q8b7EA3O3FgsiHGhOJxDXhwlDrB5zv2OoXCxVSplcuQKoegeOgG/5D5t0xAYOC2wEfIJMNoQDlNvRNJEDchuPAkZzQK/9CscCOSrgrkG7lCy2dteo3ArzLezAO8i4dm1JE32M1oguA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(1800799024)(23010399003)(36860700016)(5023799004)(11063799006)(261009223327099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009220027099003)(7136999003)(6133799003)(261021123027099003)(261021135927099003)(261021121427099003)(921020)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261022075727099003)(261022115727099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	I/iRw3KwGCqZQ9gNzkvI+dlDK784ZHl/j2e+/9iy8Jc1Su1QjTV9AdLJOdaGy8ImokdkY2ALszL7NMwxdm7ZzFZqA+E/cugkpN1sRt9CKPftvsbtKe7pbrIJygHIOFEaTZanqt/lhkZRIgf35oKLPAj4c9UVK+9sloK/XsiKit+DhRznraDsrCRoP3rNOnfdkrLWpM8tYEQZYtDh1UFnje5jS8bUOYe43FVdBaOKMcb6GL92YjOHPXs21P7XwjKFt784sdUz6yp+uWO9ycsCFFOAiPpJFHHLParG87yy91Roth9F37CSN6O31MR1mvjVu2Qo/RS/XUx7rYjuhcQTt9zl+yMuL4u9jVcIND+njEfBF8/Vgmp4y4j9qye8Ten4dO04dIi3ROzbR6HnkZT17xMVQG8SdWQi/XDrF/86OoWk8N5KTi6++uUivjsH9xB1
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:31:11.2678
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c91c7f35-d473-467b-1b06-08df5f452685
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000009A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB055708

Description of the feature:
--------------------------
This series proposes the implementation of a remoteproc tee driver to
communicate with a TEE trusted application responsible for authenticating
and loading the remoteproc firmware image in an Arm secure context.

1) Principle:

The remoteproc tee driver provides services to communicate with the OP-TEE
trusted application running on the Trusted Execution Context (TEE).
The trusted application in TEE manages the remote processor lifecycle:

- authenticating and loading firmware images,
- isolating and securing the remote processor memories,
- supporting multi-firmware (e.g., TF-M + Zephyr on a Cortex-M33),
- managing the start and stop of the firmware by the TEE.

2) Format of the signed image:

Refer to:
https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/src/remoteproc_core.c#L18-L57

3) OP-TEE trusted application API:

Refer to:
https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/include/ta_remoteproc.h

4) OP-TEE signature script

Refer to:
https://github.com/OP-TEE/optee_os/blob/master/scripts/sign_rproc_fw.py

Example of usage:
sign_rproc_fw.py --in <fw1.elf> --in <fw2.elf> --out <signed_fw.sign> --key ${OP-TEE_PATH}/keys/default.pem

5) Impact on User space Application

No sysfs impact. The user only needs to provide the signed firmware image
instead of the ELF image.

For more information about the implementation, a presentation is available here
(note that the format of the signed image has evolved between the presentation
and the integration in OP-TEE).

https://resources.linaro.org/en/resource/6c5bGvZwUAjX56fvxthxds

---
Changes in v25:
This version addresses Mathieu Poirier's and Sumit Garg's reviews on v24,
and the Sashiko review findings.

- remoteproc core: call release_fw() only from rproc_resource_cleanup().

- remoteproc_tee:
  - rproc_tee_open_session()/rproc_tee_close_session() replace
    rproc_tee_register()/rproc_tee_unregister() and the TEE session
    is now opened and closed in the rproc prepare() and unprepare()
    operations.
  - new rproc_tee_get_device() to defer the platform driver probe until
    the backend is bound, and to create the device link from the
    platform driver;
  - factorize the TA command invocation in rproc_tee_invoke(), use
    guard() and lockdep_assert_held() for ctx_lock;

Note that a failed crash recovery still does not release the firmware
in the TEE: this relies on the generic fix proposed in "remoteproc: core:
Clean up after a failed recovery":
https://lore.kernel.org/all/20261124071409.972-5-hyz3367@gmail.com/

More details are available in each patch commit message.
- Link to v24: https://patch.msgid.link/20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com

Changes in v24:
- Rebase on next branch to fix conflicts
- add reveviewed-by in Bindings
- Link to v23: https://lore.kernel.org/r/20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com

Change in V23:
This version drops the devicetree node describing the OP-TEE remoteproc
Trusted Application (remoteproc-tee.yaml and its
"80a4c275-0a47-4905-8285-1486a9771a08" compatible). The Trusted
Application is a firmware service, discovered on the TEE bus by its
UUID, so it does not need to be described in the devicetree.

The st,rproc-tee property now references the OP-TEE firmware node
itself, followed by the remote processor identifier assigned by the
secure firmware.

The mode is selected per remote processor: a remote processor without
st,rproc-tee is still controlled directly by Linux, so both modes can
coexist on a platform with several coprocessors (stm32mp2x).

As a consequence, this version:
- drops "dt-bindings: firmware: Add TEE remoteproc service binding";
- updates st,stm32-rproc.yaml: st,rproc-tee references the
  linaro,optee-tz node, st,syscfg-tz is forbidden in TEE mode, and the
  example no longer defines a firmware node;
- updates remoteproc_tee.c: the TEE client device no longer gets a DT
  node, and rproc_tee_register() checks that the phandle targets a
  linaro,optee-tz node.

It also addresses Sashiko review findings on v22:
- remoteproc_tee: fix a deadlock between rproc_tee_register() and the
  auto-boot work, make the teardown paths uninterruptible, always call
  rproc_del() in rproc_tee_unregister(), handle the removal of the TEE
  backend while remote processors are registered, and validate the
  resource table address and size returned by the TEE;
- remoteproc_tee: REMOTEPROC_TEE is now a tristate, to avoid link
  errors when OPTEE is built as a module;
- rproc_pa_to_va(): use a phys_addr_t offset to avoid truncation with
  LPAE;
- stm32_rproc: parse st,rproc-tee once, fail instead of deferring
  forever when the OP-TEE node is disabled, and keep the original
  remove ordering.

More details are available in each patch commit message.
- Link to v22: https://lore.kernel.org/linux-remoteproc/20260414152904.1679724-1-arnaud.pouliquen@foss.st.com/

Change in V22:
This version removes the st,stm32mp1-m4-tee compatibility string,
which no longer seems to be accepted by the Devicetree maintainers.
As a consequence, the stm32-rproc-tee driver, introduced to simplify
the code, is removed. The STM32 integration reuses the existing
stm32_rproc driver implemented in V19.
- Link to v21: https://lore.kernel.org/linux-remoteproc/20260317180329.1207625-1-arnaud.pouliquen@foss.st.com/

Change in V21:
To address Rob's concern on v20 concerning resource declaration under
the tee node, the child-parent hierarchy was replaced by a phandle.
- Link to v20: https://lore.kernel.org/linux-remoteproc/20251217153917.3998544-1-arnaud.pouliquen@foss.st.com/

Change in V20:
Introduction of a dedicated stm32_rproc_tee.c driver and of the
remoteproc-tee.yaml and st,stm32-rproc-tee.yaml bindings (both dropped
since).
- Link to v19: https://lore.kernel.org/linux-remoteproc/20250625094028.758016-1-arnaud.pouliquen@foss.st.com/

---
Arnaud Pouliquen (6):
      dt-bindings: remoteproc: st,stm32-rproc: Add st,rproc-tee
      remoteproc: core: Introduce rproc_pa_to_va helper
      remoteproc: Introduce optional release_fw operation
      remoteproc: Add TEE support
      remoteproc: stm32: Create sub-functions to request shutdown and release
      remoteproc: stm32: add OP-TEE backend support

 .../bindings/remoteproc/st,stm32-rproc.yaml        |  50 +-
 drivers/remoteproc/Kconfig                         |  12 +
 drivers/remoteproc/Makefile                        |   1 +
 drivers/remoteproc/remoteproc_core.c               |  56 ++
 drivers/remoteproc/remoteproc_internal.h           |  11 +
 drivers/remoteproc/remoteproc_tee.c                | 667 +++++++++++++++++++++
 drivers/remoteproc/stm32_rproc.c                   | 281 ++++++---
 include/linux/remoteproc.h                         |   9 +
 include/linux/remoteproc_tee.h                     |  97 +++
 9 files changed, 1096 insertions(+), 88 deletions(-)
---
base-commit: 3badde97ca403d15d9289d15fd3b731a954417a5
change-id: 20261202-rproc_tee_v23-b4-8e4faa0aa281

Best regards,
-- 
Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

