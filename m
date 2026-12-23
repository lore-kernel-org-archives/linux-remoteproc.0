Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798000954;
	b=OKE2y9VmovmRAHBqJi2od979FhHox6WGcquHLCd79QQxpw6TDy+Msco3DygEA/Oxw7wW
	 ODtewy1qoYt1mqtlA+XBqFVZ1MYvCiI1F3nDi+Zz0Xvnc0Cv9gwf/TZskiey7l7P1mlbR
	 aa8VdZ5pGk2NqJfOjm7RaYmuzgDdIdzHTk/1QrssDOlPmG6VL3UJfW7bLrbbIDopaN7y0
	 Cg0gi+0DILSo34GY88DmdEO2tupU0o6M2RaDmBIu8xhbtl3XlFVdb5t8MHWNkOIbLxn9H
	 NhtjAi/t8gQrB2ZgcW/E9PeAB2aqKIAvlnf0J9U4BcKmpXr/jNGrfEjdaObyOGNh+Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000954;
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
	bh=gFrwbahu4ua+8aHKk+02R0LcF9WTldU17heF3H2yGlE=;
	b=BVZtBoeCCR3m7qKyrU0dx+sMiFtMwo6KdZAlXK/uatKTYsqr4TwTnm7nDxtfvx6/6Qjj
	 R2opVjM43CNXyZKKSKqHS4k/BLNCul8IN/sN011rMC4fA5D4e7qrvAgzH5PALyI79XqhW
	 peFEOlKvih0Lbkbwoha8GgCr71l+95I/gDlpKtLHhNiVAB6MfU2Khnfy9vYRbNaG9aHg2
	 MjKxKjxQHZ2VC/l4b43/6jY0pKjzWDMbvp6OyxheQop/KugG6VRbW8JjfczejXBvRrKm5
	 5JhYT9PqGJgmLpdoWXiC4KSdJvt9PHc+oGuq4tMKBr0HRS24xOfPWHOBtqc1O/LPvNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=PaYB1xE9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021097.outbound.protection.outlook.com [52.101.125.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70426606A685;
	Wed, 23 Dec 2026 04:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70426606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=PaYB1xE9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ym5hTevW2NhqXlxkR9mkd79fpQbqXXOw7hxj4FWZoYY3swFrZXHpEgOlIr9KUn4wmOtkWGFhsUF7Nmf4vmvC0NX1uA9iQQ92Frn9NlCoBHwyfRofnuBFpZzPJ52Jp68W9OjSjMBY8+7gnso40uAER1EXjXKWTtG4S4k1jqvqB6LJMkYTZOlsxT7fdpX+Bf2b/Nn74VmjO00b3S6TKhXoc+rYrllIR3jjuYg/WDiUqVFTe4NDp/PvhkCv9UIOEB38Lp2RHFiEHtLGfh5+J3s5XiMAAbxTADkRoVcU2miQDgnsQJgwvJIn89dz/OuXdzmyw19RwyuyPnnWJXlxibra7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gFrwbahu4ua+8aHKk+02R0LcF9WTldU17heF3H2yGlE=;
 b=PuRm5S2y3caDUpbiyovEfxs44nhy8VQWHJmc43rXml5jq2nXdOnBWpiiN+nWlrVqQULgYD9ahXeEomDPTRIqxO3fin5Nv5dUjEncTuv8P6FhOVRre3mGN/tDBQ4qj2/zf7LNxKL9FOkm10LweVMBb5TxKcJsJAEICTkEvK6AG4hS+45HgCIIAzPumICX0HApoLQN9rKX9aZrbnkjkOu5drxQfUn/zZyc+hjxndNKk9ZuohrSURCOzMcbgOQ43FUm68GzQOFd0mBK3nk8fMRBYkWDGsxqtHpGOPtodouCB3655n++vOe2J1o8roO2jx1wMGrYnkZnfNjIGZZNkGMgXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gFrwbahu4ua+8aHKk+02R0LcF9WTldU17heF3H2yGlE=;
 b=PaYB1xE9TgHdhksI1Ar8Lxv4KQOJCLU0lQJtApZxTZT65XLWUuNtTdNdr1v/o5mPHpsOgGZRMmz8jLRCNEX56s40lQQYk2RaDaAExQbJ7Mp+ApB6JWhW+JZSIY1nXsMqNd8CLnLsJ2aBym+YFCDSSYe8XbR4WKMFLC/xFMjzvhM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYVP286MB3728.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:36c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 04:42:28 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 04:42:28 +0000
From: Koichiro Den <den@valinux.co.jp>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Francesco Valla <francesco@valla.it>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Ohad Ben-Cohen <ohad@wizery.com>,
	Loic Pallardy <loic.pallardy@st.com>,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/5] remoteproc: virtio: Validate vring base alignment
Date: Wed, 23 Dec 2026 13:42:07 +0900
Message-ID: <20261223044209.2741220-4-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223044209.2741220-1-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P286CA0072.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d::11) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: b818a990-82f9-4897-36b6-08df60af25a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|56012099006|22082099003|18002099003|6133799003|10067099003|261022075727099003|261022115727099003|261022113327099003|261021123027099003|261009223027099003|261021121427099003|261026121527099003|261102130727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	0LHqweO4RN3s8NjFhDdNwopffzWMI6woJnYi5+D7qU1J29CwdkBg8ua8lP9TPHH1TfLhjr2sINWlfUo9TuGnEs4MkxZLHgQPX+dWntj8eZ6P1oRDvdSoykZHkDZdpXGg7NAQSErYqA54J+70mfrY3wkCo1HYqM7bLkddYUxIT+i8p5NPxVBAXjeKY/o7L4J+RHPbbMY0xAfV4WqEqdQ6IN00gV98USK+R4qK/97LaMx+Fo3yMM36LO48WgSDPnZlFndPqqIJPvGi3c92lNXvaTDeDXrvDwcqpaBfH3m83AzgFjaOxRYjWGELaGssQpWwq7DGBA5bewcFjTNqK3HmrGKQpJOxiErwxEDIid3pq++ONDUcc1JEcW2AqM791hKfXeQi0DnJN9AWulLzOJ6yZ6kcjrEOAhPRe0f/wKgoc3r6qd/186+5kul1M2bd5CsUHUgrCzHRKFK9omvO8ausTNfxKjoscfqVyt43fAYxG5fxt0ed9UmsPl5DBqxg0B4agP6cTHjiXlTzyT5YZOj8+wIPAL4R0AiLvu3dLP1lzIZH6NblpO57etW/wrg/wZh5BRNtaUpG8+8NDueYlEtkNnS2cMuJDzNYNVdLurnYBAgre7aOXlgGL12NWTvn8FkkGDI14B9P3rsEevlPkRl+CYtXVtwwE0CQoC9CWMPWR/4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261022075727099003)(261022115727099003)(261022113327099003)(261021123027099003)(261009223027099003)(261021121427099003)(261026121527099003)(261102130727099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WVitHCK0yenNSXgGV+sJDxiqHK+PtquCYeONblEMA5Or9WYI8C45BDFOQnSZ?=
 =?us-ascii?Q?m+F/KzBLmp736I++cvoBE2e0w6C9lne/LZwXasfuWBzL+P3M0SRg1dVFyKgB?=
 =?us-ascii?Q?6ownlw+bCNw9ePmJgGmXEY2nELFQPUEPaKjrOF0fc+aUXBEA463CLPWuaTte?=
 =?us-ascii?Q?8det4qfLdA5mJxjgyFDo/J2TLHEvTg2cCGhX8wODMsCssTC5qEddqjxB/3+F?=
 =?us-ascii?Q?Pnx9v/8tE1IqkTgDUAKV/E+7AXcoaE+O6YwKvlMCnS6A4mjGUE9l+gqY5sJi?=
 =?us-ascii?Q?Vqkcu3d85baVjQcDHLmjzKJqy04tB2Nt+EwL3ScDH57KJOdm5QPfM8tEOrZW?=
 =?us-ascii?Q?mohG2cMafzMJP6qOwZZAm5tQh7Rp8ec5o3qX2rg+W7AjtULWNhDMObplfdPZ?=
 =?us-ascii?Q?KckaTGB9SatElAJWNwcKHBXzitHYCa8p0XYGbnp6e+65m7FZpLnc0Tx807U/?=
 =?us-ascii?Q?xYUSohu2q7eZnsREBYT3doc6aKw/U9ROkb664oby9nX/ApjHT8IkWy/6yd1A?=
 =?us-ascii?Q?trwKQ9yNHedAL6SbGdLvzpaZbdO9xfUD1oduHqIXVd7lCSUjspya+C0UOMs+?=
 =?us-ascii?Q?52XIgO+o9WJANWE8kCRUHJ8rLYYRjRvrqiiVVkQyP12k9wSgXdsri+7N6X4e?=
 =?us-ascii?Q?SYD6lzpFiGbJrmzVnKhMnsvVqg2uJkTRzZdXgMuu/n3bt/WGOgQxb2L+IRfI?=
 =?us-ascii?Q?59WvJCsZZFk2sR4DWlvyS9mlBm9ITmHMU0Gxymtlww1+BXyHM/39Bm6z8FNC?=
 =?us-ascii?Q?WKAMfvMDycJeZNfdQAIKVNwK25NvQcIlpnLqnYXGrGyVYg2IVPDXzvTtJXWX?=
 =?us-ascii?Q?YFy0YLwCJXUilhHXy36tOY6DpaPqSDztsrkMIktCrPxnV3rvVdOuad4KVnEo?=
 =?us-ascii?Q?mVysjYiItLXD7K2+jkiiGKNIJb8dPrXOwH7LpW6DLfO+DUtWgTqeZROG5zwv?=
 =?us-ascii?Q?hsJM318B+j+LlU2dTYL5KbmvLE54UUmDibhJKHEeZCzaXpcjyP+hL0104dJT?=
 =?us-ascii?Q?8Be8vnrC4+9f4hHRoRWcUTxnWOtrftKv+2ohWk3DrkkxsnFXhbvLRQEauKg9?=
 =?us-ascii?Q?AqCUYl+mZ3UMamysN6z7n/o1aAIRJoPKJ8DwYa/M8poSBjmkY2c+IMp9nbVV?=
 =?us-ascii?Q?lSYLE+DyDpUnF/G/89BWs2c7qCePBVn02kuCWfKMarRnBeBGsI1Nn8IMyUaF?=
 =?us-ascii?Q?ZoGxcmGxLzbAk+yvIQDAbJ9TTquQzzNvTiEK6dVwWeqx3brvKSyeqNT1ihPe?=
 =?us-ascii?Q?ZtYVscQMhQiBBWj/uV/ctau3Mu/BVE58JGpflObmeVyNw56zP8ih54W/N7Gf?=
 =?us-ascii?Q?Spr2ZMURI6POmcfAEE5FsV8ZJh5QL2qJzYOTlpCh+mV278fk1SwNNkUFWSfg?=
 =?us-ascii?Q?7FsNvoH4ZZxakYbwyD2/Kg0OuBvIxdmpP6v4TbltjXkcgSyAOlkML/imAVBe?=
 =?us-ascii?Q?GElJ5zkZyb1JvrFHH1u64BkO7J854hb1et+w+gp/L/N2TWO+ZnivLwk7UUan?=
 =?us-ascii?Q?WcQLUDZZCx9r5KXM8Q+NKY6Efnk5B1peL6e9U1VlHeEXm9ZuoHz6xIjYYugi?=
 =?us-ascii?Q?q4/y5szJVzn31b256iBOLxL2bYMUaDAj+r2DqJOr9Ru5/VTb1TQWNN9IXzFl?=
 =?us-ascii?Q?VVaeaFkRJ+VabTt2CoGwrev4dki56qUt5SyqIUbTFFKMYztm3fCB9sCkoPeK?=
 =?us-ascii?Q?nL67Ghr7v9awj6zt2vb+DdD7vAZpSox+tGDcU/JVWw9NMkZei6Zd5qVjpY2t?=
 =?us-ascii?Q?JtYxmo3FX157zYWXaNnbexx6FGXIS/FZRJzCgwXJKrGubjWVCzW8?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: b818a990-82f9-4897-36b6-08df60af25a7
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 04:42:27.8248
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h2uwbIdilGV2K5udyaRmfwaf37hE4l1lHVr2bNvbtUIXqgRh59AWoovCHM/A3BHWwZpfWv3Z2TowpCtgaDh/Uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYVP286MB3728

vring_size() rounds up the used ring offset, whereas vring_init() rounds
up its address. If the vring base is misaligned, vring_init() may need
more padding than vring_size() accounts for.

The resource table gives a single device address for the whole vring.
Firmware may pass that address to its own vring_init(), just as Linux
passes the kernel virtual address. Even if page rounding covers the
extra padding, the two addresses can still yield different used ring
offsets.

Virtio also requires 16-byte alignment for the descriptor table, which
starts at the vring base.

Require both addresses to meet the descriptor alignment and the used
ring alignment specified in the resource table. This may possibly rule
out some magically working layouts, but ensures that vring_init() gives
the offset assumed by vring_size() for either address.

Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
 drivers/remoteproc/remoteproc_virtio.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/remoteproc_virtio.c b/drivers/remoteproc/remoteproc_virtio.c
index faebd7b5f150..ebca12bdb1fb 100644
--- a/drivers/remoteproc/remoteproc_virtio.c
+++ b/drivers/remoteproc/remoteproc_virtio.c
@@ -9,10 +9,12 @@
  * Brian Swetland <swetland@google.com>
  */
 
+#include <linux/align.h>
 #include <linux/dma-direct.h>
 #include <linux/dma-map-ops.h>
 #include <linux/dma-mapping.h>
 #include <linux/export.h>
+#include <linux/minmax.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/platform_device.h>
 #include <linux/remoteproc.h>
@@ -128,8 +130,10 @@ static struct virtqueue *rp_find_vq(struct virtio_device *vdev,
 	struct rproc_mem_entry *mem;
 	struct rproc_vring *rvring;
 	struct virtqueue *vq;
+	unsigned int align;
 	void *addr;
 	int num, size;
+	u32 da;
 
 	/*
 	 * We're temporarily limited to two virtqueues per rvdev.
@@ -149,9 +153,22 @@ static struct virtqueue *rp_find_vq(struct virtio_device *vdev,
 		return ERR_PTR(-ENOMEM);
 
 	rvring = &rvdev->vring[id];
+	da = mem->da;
 	addr = mem->va;
 	num = rvring->num;
 
+	/*
+	 * vring_size() rounds up the used ring offset, while vring_init()
+	 * rounds up its address. The two agree only if the vring base is
+	 * aligned to rvring->align.
+	 */
+	align = max(rvring->align, VRING_DESC_ALIGN_SIZE);
+	if (!IS_ALIGNED((unsigned long)addr, align) || !IS_ALIGNED(da, align)) {
+		dev_err(rvdev->dev, "vring%u: VA or DA not aligned to %u bytes\n",
+			id, align);
+		return ERR_PTR(-EINVAL);
+	}
+
 	/* zero vring */
 	size = vring_size(num, rvring->align);
 	memset(addr, 0, size);
@@ -177,7 +194,7 @@ static struct virtqueue *rp_find_vq(struct virtio_device *vdev,
 	vq->priv = rvring;
 
 	/* Update vring in resource table */
-	rsc->vring[id].da = mem->da;
+	rsc->vring[id].da = da;
 
 	return vq;
 }
-- 
2.54.0

