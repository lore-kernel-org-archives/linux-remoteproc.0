Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997128;
	b=utzjm7Wg90XWAhASLE1XnpSOgZNRY5FwrX4SIhW9S65ofaUAGAOaLzmLwaBNwfH6CfhM
	 9BkjXxe37LBWhIUrgr7vdQqnb0w3S2gb3Kbj/a4gQ8INWMymhzeCenKf/CFkCTs1khoJv
	 UJoePLNpGns2s9N/rcKExxivSBGSC0WSpKRruNoHwzzsrM8HbgrsXIPYLarvK7AqZU9jI
	 iDa1IR4SqKd3hDGC2HTYSm5P5+VQNFnzHvaNCAtePioC9MdEoPbr0Q2aOoJW9PPMI02c+
	 9NZMAsJgQYQ+oAp4SMtjZKWGHpXKZnrV+Iu/oQhrpbJnQEx8ZkCDLQ3QYMHzu1Tc60w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997128;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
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
	bh=JwVKSEQsNU8CperpxtmBTC9t76u8+sYEgKCgtzEwrv0=;
	b=v9lv2Hz96d8n3iBHszu4W555d+z/l1ylk27Gg2dHVWXkUFY7twvlh/ElNh0c/qvi7ODq
	 Y2GXj9Cwq/sm1T9c66wlyVsH1byTu0tvxvrv3OziuCA0M1uBZrdZr0S0mBE1kwQfgnCFU
	 OLGN5G0fyZtVEpQ6M9Tkz66UAlAybH9AZt847DudACr/5KwkO+N3YlB/2fDlyf6crzLqN
	 yhMReGQxfvcnWtkO/kxcRfpT871rkNceAvUclHHiZlwMvpxbvNb6j8ZUQMvsbkg3FEi/U
	 HXQC863Fk8fcPogaOl3QHSRK3g0rf44CJjN9IwjKNKrgQPOZU/YaU1iCZpOdKC1TsLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=SrtXIyTg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.1
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013001.outbound.protection.outlook.com [40.107.162.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5CE606A31A;
	Fri, 11 Dec 2026 13:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=SrtXIyTg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xNTq0cPbKW+RSe38LJgQtsyQlT4z8Z97ZiYPMbdWxZHfwh3oGAUywnYAy1MKdNiCsEvv7LpFPZH9qEPUA7V5Yvm1+7R4EmTp+MIMfdtvNaw9gZxgwbLNF5oV6qGgBvw6PE4HpWjOlwjq+YFsiNS5UVagKOoLDlBEK7RBlKclXC6v5XBFElcnub7XsQB0ESPdY/hSmgFBLO2hUlMV+Pz2FfVzrxWv/bytF+lKkTBu17iTqxW/Tmy+Tr1GoSw+3Bhj14N4iFjSJmj64e6Or5lc/flCDWWFcGdxa39qQ4S8tnM8GT9ucAI7AXCFjVzCOEBRbP1u+g1pXiij0ldjhFsTMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JwVKSEQsNU8CperpxtmBTC9t76u8+sYEgKCgtzEwrv0=;
 b=S/DvyUtlWgJBKMlp6sV2DfTnfThbfW+un3ERZD7dPjOeWTxH9VlM//2vAIdi4BV+PqPy+8rL3CbjHRt1rAOHZpK8XY2oOXLl0HCUScKH3nXw/PYxEKxk330shraA38HkN7Jf1BRN7j//uN65Z9zFzq8VS2j+VxNJQ0f8q2NtoLj7xz4YhbnfAFaz8mSo14jUxM5zWBnYNitmMw3tb0de7fX/oNELPtqUn/RBCacfAEwuJ2PdCGmqgKd+g/7mY5EPE8dxH3E7U7kZseedCJYB8Q5UhvI5yBlKLbrpdW0cZo+e+yOJmehEUJxiLhs8kZEVhGhxSV3G9k4WHHC7tER7YQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JwVKSEQsNU8CperpxtmBTC9t76u8+sYEgKCgtzEwrv0=;
 b=SrtXIyTgCbmZwYFrkjkYlRniCJW/VvtcXwY2dhGEwy5XK/z/BW/o2aPXhlFl83dRaDUWwxaqzaBdeaHKoRAdnOBnTNGDCcEKOxT7kHy0yGA6yBWTC+X3I4zvIxRlhy/evTnjilkkmLW+9AEHd53/lEbeiu0NqOCnAHq7AA9qVx57dbYTsMh7oPyApKb1ATefz3S7k59pUCpfHPeTnzQo4kk3RzrwGKpl9Ap/T/TPwj1Ro/DGoqxP7HFOHSKsvewuRo1OKGMKPiK3fL3zYqF4/RTunz916VVOwf8VjebhJdKjDBpfvld7w7J2N6+MpHSq6zp2e67LMvrUoqUWx60v0w==
Received: from DUZPR01CA0088.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46a::14) by DB9PR10MB5716.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:2ef::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Fri, 11 Dec
 2026 13:52:02 +0000
Received: from DU2PEPF00028D04.eurprd03.prod.outlook.com
 (2603:10a6:10:46a:cafe::2d) by DUZPR01CA0088.outlook.office365.com
 (2603:10a6:10:46a::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 13:52:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D04.mail.protection.outlook.com (10.167.242.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:52:01 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:53:25 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:52:00 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Subject: [PATCH v24 0/6] Introduction of a remoteproc tee to load signed
 firmware
Date: Fri, 11 Dec 2026 14:51:50 +0100
Message-ID: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAPb/G2sC/32NQQqDMBREryJ/3UiMqYSueo8ikqQ/9S9qJD9Ii
 +TujR6gmxnmwczswJgIGW7NDgk3YopLDUpfGvCzXV4o6FkBKKmGropIa4p+yojTpnrhtDCog7X
 SWmU6qLU1YaDPufkYa56Jc0zf86JWDvxn7TApnPUG+wGdltd7iMwt59bHN4yllB9Wi3s+tQAAA
 A==
X-Change-ID: 20261202-rproc_tee_v23-b4-8e4faa0aa281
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D04:EE_|DB9PR10MB5716:EE_
X-MS-Office365-Filtering-Correlation-Id: 0dc968c4-d139-4063-82ac-08df578deec3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|23010399003|36860700016|1800799024|56012099006|11063799006|7136999003|261009220027099003|6133799003|261009221227099003|261009223327099003|261009221727099003|261009223027099003|13003099007|921020|18002099003|10067099003|261102123227099003|261026140227099003|261022115727099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	GXYv2LcQpj66Z8b4iu6hqdHmxwczn5WZbQhyWdVHjzw64gc3OvCbuBD8Ypq+33QEYIwdFd5PRnT+k4vkj2eYU//d7Nnks/2PbZH3f+w83QxVd2Eg431QE7qWlpaDWR7vnQrdEpTv3T4Gpu1JMSBsX8aK8p5P3WagJ5ouEDtLpBe96x52G3xTGsmdUod3MmOSFT6DoCFuusmgrW+3RwdjtXYPESC3JBmCqZCuBrqgQOZ5Nsu0VQT+hhsRLW3YNgIILCFOQqBP3ZHTD9k8MSQ7o/wi2SlaLuRxbztkj0kFq5YN7OZWl8rEWWhgRFmL/6vvgl2WcC9uxU1MnJik7zkKo+iB6tFDh9myGS20m+ZG5ocmD2LSJPDYq61sOPqS9FITbDt3GUCTju/UQ8YYyHtfPk81ugL18LrmwPwodnIO2Ld+RrNOCTmunsGkHiEiab7tpeR0u6ducumSl3Wbhuzcc4AoGd7YDf3nOL034WFQ7ele40JiAEoaK0cBXmf9gtmRkFsyKVLHQiJeVxgdosA25TLgHzmvXiULdm1iundVzVp9ykT2pzcfV31lVlEaW5qBOwR16Y1cPwi+BxhAEmllWtDdJ1c1RsiCIv4pkFeRgz24ElQKpjMs05ywvj2ocAmAI00LNuh5yQIj0TF1NQ0q0q01aPSbhL8aNIQ2Y3GlyhDKc1ZF7EnHRv7yxNdlasizb2KPCd5/oreDfEQ8uzyVWg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(56012099006)(11063799006)(7136999003)(261009220027099003)(6133799003)(261009221227099003)(261009223327099003)(261009221727099003)(261009223027099003)(13003099007)(921020)(18002099003)(10067099003)(261102123227099003)(261026140227099003)(261022115727099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xgFK8pJ4QAP9o4u01bnceaxVu5035IlL9PXFqx4jmlSgcNaCLCHIJVqogJA8an1GX8ZSkkt7mDqtOxSEvGVY1w3rcAp4wyimM4DW/9zW6Xo3V6JGG/AUNjso0JN6iHBqDusJeY4jQ8k3vtMQfEygIDPo0he/BzzpibBLUaf3gxZvCbu50mKY8g+0P4SyCMc+e38mzQiJA6cTwzXqsB0wAIEqUBp4SYvJwtK9NZ3he+eHETHxjLx0SA3aISSjcvRAy9LyN9kO6EKTFwiGY2hmk/B01J3xWiOj24iXHIf2nvRMhdAmuXJ6h9MAFQCugWAzNrG/jtWNHPayfDiP4W5+J4GcW8jgl0pUCXIzkDgUByI4Ov5761zPoeT0cE2/xrSF5uzqjB49I4fTEao2Ns5KcHHAFQ0UV57Uf79WOvMaFsJ+LpYdpkwos6hk7X/owtDb
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:52:01.6479
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0dc968c4-d139-4063-82ac-08df578deec3
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D04.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5716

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
 drivers/remoteproc/Kconfig                         |  11 +
 drivers/remoteproc/Makefile                        |   1 +
 drivers/remoteproc/remoteproc_core.c               |  56 ++
 drivers/remoteproc/remoteproc_internal.h           |   6 +
 drivers/remoteproc/remoteproc_tee.c                | 773 +++++++++++++++++++++
 drivers/remoteproc/stm32_rproc.c                   | 252 ++++---
 include/linux/remoteproc.h                         |   6 +
 include/linux/remoteproc_tee.h                     |  88 +++
 9 files changed, 1153 insertions(+), 90 deletions(-)
---
base-commit: a21c526989fc9da50aa3760e664cf387e14ff24a
change-id: 20261202-rproc_tee_v23-b4-8e4faa0aa281

Best regards,
--  
Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

