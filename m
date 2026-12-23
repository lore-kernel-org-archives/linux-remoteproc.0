Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798000952;
	b=NXj9yAQOpksd1CBtlbJ9Owyz0xYrmMl9CS9jlpaINCX0sWckJkSGippyVvFhfFTK+KZs
	 ePKj1MGCzQUEZ5qaDEfWYBMUaDlAoF1KVLBJOdRiSwEimMhbO07y3IM6a6QLkVT1hybm+
	 fLEm03j2LiozQzo8S6GBs6Qg0rEX826zDuqqAcG3AGnwPYNeoSZCXz0UsU0vrtUt40wAz
	 zwDgW8FrfEFIIaEMQamYNQ1NO+N4gHTWk3shQfq3XoX+9/n9nlDWZ+twVgbx9bQCZA14U
	 orTZa2kRmFZx6C4o3Y92KSvXd9otcCX8DCiqKDgROsoRItWTAdLRfvSwGkcNURCWbgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000952;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=hiuqhu2Eswu8h+SQ1VL2rPt95pjEXJOHhefpxKC/yqs=;
	b=bBpH1BmhUZd5W8kuSslcOlb4DioMmPq0/ahCGXGAgfYfwXb5JTKJjqNi+xNV28ZdkCyG
	 MrEmt76c8MmKf8LZVmLebvz04Ms0JOj9egaHpUoqKQkS/dukBYNboLj63T9QdRDbUM39u
	 +kJJxifiJq/rIWi0Al67PzpE3ECyK1eyPcMvbb42LVPO0z6eIsvZD12DbKW+Abj652d5O
	 uRujt92EWt8aob25Ex7+HFgjSnHgsI7+hjoQggrChKrQshPg2LHVD3DrK+zq/GWEitY+e
	 LPfxT73U0u7WO4SU9rY7TliNDYVgl2GG6MlH5qlvMYGhc1V8nQ7LPVR5spTSJZ6kdNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=LA4PET5V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021097.outbound.protection.outlook.com [52.101.125.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01BE606A31A;
	Wed, 23 Dec 2026 04:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=LA4PET5V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sZ6fT72d2UkfuB8Si2IT3b++ZgKNyKkEFeX3WA8a65R+L/ODMlSMLG1kJYLM057SQzXbtnTX5TOc9UOVCXagc6CEibiz6MhofVipN8PELgIFDofHkVv/PR1KKXmSVBf61hBZc7skuN5TQ9r2FrsUiBTRzevSCXu++HQZWAKROIAowg9EUSjl1vaHL5e0Hv5P5e4Ru9RfT0zsBBS7Tg9HJNF7V7tAuOO7gvwlg4HH5YifL1nsdQxcmRfQ99Q9lzHQXjtpC93lN+qwMufdBwYow1FmJdY5SpZw9WdzJJBAGzURhzF0RyXqUhE9yLYXR2qLuVEb4QbnRTPD3LTLxy0tDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hiuqhu2Eswu8h+SQ1VL2rPt95pjEXJOHhefpxKC/yqs=;
 b=NipY/wPwisRM9xKZp66t8lOUNrx28/IVhUCgjODKcwb8fJt1u5cWyE3l0QYryAVIafZdCfWgWN1gWubzdEwIMiAFryg3/Nj4N6DNoEVx/zTgURKVrjs9XJczyijCi5ainRtYF7++0pgegptO/bTeoKdFaATYMgPJJ0vH7vrhvOKcCIOGjQcqOTJpufnjh1MEXeUo3TZYHCnYmLo2lS1HJYVjZRnt97Je68rl5iWHr/p1t56YCgEFCCs1lusqmwlnWDCiDcQ1q7YWjaU0DAbygnFtaPEkBd/DeNFb/+srrWFPc/KgPR0+dYYTIK697tN1OgVoaQX9Qr7YRB/0jCXLWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hiuqhu2Eswu8h+SQ1VL2rPt95pjEXJOHhefpxKC/yqs=;
 b=LA4PET5VBeJv8Af2oX/CFfYE2oERDdp8uGjYWnGB8wXbG2wQWPKFXrDE2xn+NTE6/RX++VPeWGKqhpCP1/ykR39azCO0IBu93EneGoxPMjOPjAkd70TN2aItRJz6I9mo+mNJ6H1NH8GM1fy6wTIXFjEocpGpisH/WEegr+o6iB0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYVP286MB3728.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:36c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 04:42:27 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 04:42:25 +0000
From: Koichiro Den <den@valinux.co.jp>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Francesco Valla <francesco@valla.it>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Ohad Ben-Cohen <ohad@wizery.com>,
	Loic Pallardy <loic.pallardy@st.com>,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/5] remoteproc: core: Validate vring alignment in the resource table
Date: Wed, 23 Dec 2026 13:42:05 +0900
Message-ID: <20261223044209.2741220-2-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223044209.2741220-1-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0343.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38e::11) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TYVP286MB3728:EE_
X-MS-Office365-Filtering-Correlation-Id: df72f399-8523-4bee-1107-08df60af2469
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|56012099006|22082099003|18002099003|6133799003|10067099003|261022075727099003|261021123027099003|261009223027099003|261021121427099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	jYNdEsDAC0HMRhf5Eu8KGMTAZeHvX0YTIyQThUn5QA19TidyUn14IeGRUAsHyGQTOIyCJynzpu9uhWa0IUgRKWTlv/uB8DoxkmzkFQnJZiNPLunwjXSm3WFVVhZQRPfYUimqnemUys3FEJNnsHO0oOBMo0wVQRXRgrKvCn4pczxYG/YHqNkTd4PvC2DSGW+zUiLI7zcQfsMd5evdh2vk4M+MgfJRuV1uuXNk6BZ9VLBZ1vYQqp3FjIZgHBtuMJ3lISjRj9t+ciWXUvRJSFNxeIYgXFz6sA87bVI2XRocrckD/TVbZRZKNZHaQ/+gxwWeg2vb+jYiwOvkBU4h0zZHfQppREI1X3RrWxLNmdeNx3qLGRLNgvSBowbWzg0SssbUFukC75zbXL0ymic4SCNiGr4tD+xSvJ/XEVdLndcynOjiU4TTs32u74RcsBNf1bQtsw1JhqQNDUiUfRoJYRrEfEwV94Fkf8+HiEQnpnO5QSth+3LpiwJ8hCCwGoh/QVS1DJPiKGbZd4qLwdirgEGDf0naZFM5XoVp8RUCQ90jt+AWK4y6uF/qIOxz3XtzlnOMBvHLGOXO6+FtTEnwXa/8ED+iP+fodKwQ3Sfb/mqoPU59OPXkHezQaYxkP7Mdp4o7U41ZVMnVnbj6GOo7A+3hvQZ1XK1BIR0m39EYosSCm6g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261022075727099003)(261021123027099003)(261009223027099003)(261021121427099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?i7BiWU/59fezdXTJ65wVhiYbdHMHHW9TFq5aicotdcHgKBZlQVaiQOYcJOI7?=
 =?us-ascii?Q?N1DBru3q+ENYYp9yGfk2FSEojyWJoTeye5H3y8deDZEydIPJNvt7NMgqCWO7?=
 =?us-ascii?Q?LJOO+Guy41u0oAnzIzo9UyGFRCVKG2gU3uA1WUg1Sm8rpNDieezRK94i822I?=
 =?us-ascii?Q?lhM2fZvDaX9NuFcvTf7SjksNwKvaON3fMh3+F4nOpVMxK+u4L9rLfC31kO9D?=
 =?us-ascii?Q?vOECk0FkaI3dXNqm9FZwutYl/NcLzhh8GCbbRsQoPmxj6c+nmlSXR6Yu9DlZ?=
 =?us-ascii?Q?Z0AXp1ZRSgEdE0Oust7ZCDjnxSLWZhotWRdz7qBaNiD3xORu0mIqMBDWBOfu?=
 =?us-ascii?Q?mZJYMgRmuWWnXXCW6UtVG1yb9CqPgLqmO3zdZk60rn5C1CT6b9dadzHiHAsy?=
 =?us-ascii?Q?Rx1k7l7Rzkblokwxol/HjcKXmyQVy5QXiNASFBdkPj1vdShnHtox+Md0RxcR?=
 =?us-ascii?Q?DoqzYP+rv6JjfBFjdB4DF0cvi/ce011/cpeEuoD+DCWBN2J1BbfSCFdlpV6y?=
 =?us-ascii?Q?Mba9J5trPIaUmdXjEHrm6EU35T2rzjfoxmGrjtoUZQIMw3sfTg7xoUOEPNL8?=
 =?us-ascii?Q?nIUTwNavmvjwMff/JZbdcATT0co0nQ6rBLUxrkAJV4rWhkz4LPrx2sNXaiYA?=
 =?us-ascii?Q?X1b8RyoFYshU4pL1INBlTzrv3FSdEiFY0+EDO7HNr0U7G9xR/qLNon6AzlLW?=
 =?us-ascii?Q?Ta/zAdEmFebJS/jcjvSPt+eYFmuw+ZDjn+M2A49C3v/gCN2C30tCNXlGCbS5?=
 =?us-ascii?Q?ZpUy4F7NvRCj3QmVO+C5EpXvul430Ti4pS9OJxGs6yTetLSMawnvYn9UPyIb?=
 =?us-ascii?Q?JQ42uhkAdjXJgO1o+BcHfxLo/7Rtk9eka/yuo5Eyi9EpOAnP5DXOpeY7gWmV?=
 =?us-ascii?Q?cLyZaN+UNmCuSIMCzhemsYl4b6u1xZ/GtxMWIiHEiEWB2+dyWdkJKbk/E0xr?=
 =?us-ascii?Q?FYLrJViqu355GRCJkbeqtnRwEAN+V6zdwnnZTSJ6CiNMlUyNfZYl6VEHChWW?=
 =?us-ascii?Q?fnyh436tQ+QbwbGUm8YADFRju12QjI8XlRv6LgBgXEgakJ0CMmobCwbCJasi?=
 =?us-ascii?Q?EqJYIDNFXXHWS/IpxkhHYBH/CIdnyo+VFzNyZtd78WK7ikhsinlepQZ1nnGR?=
 =?us-ascii?Q?zB0Zn+whwoAWP06RbcFa6+kg7+cHk5CM1eweoN9g6sdKk65Urywt8O4ryo3K?=
 =?us-ascii?Q?zL4dlPA7tWP9aJSLo3R3+6puDZ/UXrFb9XfV+iq7pI+rzQtrvz8WIUyCQWvx?=
 =?us-ascii?Q?DLR0I7xGiPZrm4CuwY692pgw4GMVDnK1uZGjnpG7lATghztmARI0/8zzKrDf?=
 =?us-ascii?Q?UtpHXFwNkakuaAML4/dsDfHaWio8T4VQARZ2MBKTu54zSM9AmhZrSW4zKos3?=
 =?us-ascii?Q?6ZrfQ+Be81MbE4/qPtvYkmGmQKP3FmcQhBo9a+QRmRpYLKedR8nrOFzwwmdu?=
 =?us-ascii?Q?1foiomYkrO8Ll7ZLp9yw3ayFSxpZas+tIsdY467TWrlTu1d6uouds2iK/l3o?=
 =?us-ascii?Q?ExB2z0CTjRWO4i3quMt7mDcFCrKppdwiii7vg0Raafc0n5LjwtbsBui9kEBx?=
 =?us-ascii?Q?G9JmrfT9Cn5Gloy1PYRhJpTW2MXuvmAvSYKW0ApTIdVHADIdJz8tZsrFEobd?=
 =?us-ascii?Q?KfEAjl2f2RO5Mv5wrRe9K+Uc/+fGE6S8Vhu3kdGxQ8g5Oqv8r7kr8YmVVIEP?=
 =?us-ascii?Q?p9Q0XuWNuGVau733jXXrDpIvjuTIE/lXfvpB56zhaNjS9og/LD8X37qB9Nm7?=
 =?us-ascii?Q?uUO92K7LcCyKjQlAQibh56fz9ZrCzGwl5dtqv5yYbfoah/9I1NAn?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: df72f399-8523-4bee-1107-08df60af2469
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 04:42:25.7651
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BYQgsIZW/rzG/0vOH/OANYc0R4LpEJump23ZNZ1+/Gd6op8GjsPnJbHBqehsBYwuuV5ylKtdQShFJJuliQ6tvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYVP286MB3728

rproc_parse_vring() accepts any non-zero alignment from the firmware.
The bit masks in vring_size() and vring_init() require a power-of-two
alignment. Aligning to one or two bytes does not guarantee that the used
ring starts on a four-byte boundary as required by virtio.

Require a power-of-two alignment of at least VRING_USED_ALIGN_SIZE.
While at it, use %u for the queue size and alignment in both
dev_dbg() and dev_err().

Fixes: 63140e0ed2e6 ("remoteproc: remove the hardcoded vring alignment")
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Commit fa2c25b4add5 ("vduse: validate virtqueue alignment") added
the same two checks to VDUSE.

 drivers/remoteproc/remoteproc_core.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 34214ad12c11..8ff4cb50bf2b 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -25,6 +25,7 @@
 #include <linux/idr.h>
 #include <linux/iommu.h>
 #include <linux/kernel.h>
+#include <linux/log2.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_platform.h>
@@ -385,12 +386,13 @@ rproc_parse_vring(struct rproc_vdev *rvdev, struct fw_rsc_vdev *rsc, int i)
 	struct fw_rsc_vdev_vring *vring = &rsc->vring[i];
 	struct rproc_vring *rvring = &rvdev->vring[i];
 
-	dev_dbg(dev, "vdev rsc: vring%d: da 0x%x, qsz %d, align %d\n",
+	dev_dbg(dev, "vdev rsc: vring%d: da 0x%x, qsz %u, align %u\n",
 		i, vring->da, vring->num, vring->align);
 
 	/* verify queue size and vring alignment are sane */
-	if (!vring->num || !vring->align) {
-		dev_err(dev, "invalid qsz (%d) or alignment (%d)\n",
+	if (!vring->num || vring->align < VRING_USED_ALIGN_SIZE ||
+	    !is_power_of_2(vring->align)) {
+		dev_err(dev, "invalid qsz (%u) or alignment (%u)\n",
 			vring->num, vring->align);
 		return -EINVAL;
 	}
-- 
2.54.0

