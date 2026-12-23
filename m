Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798000955;
	b=rRJkpYEx1z1Z9aWtKop1x0INRq6FC7g2rMQnwq0goB+8VEeIUVqzGb1+hfDgs4uqG1TZ
	 CKxEQ4+i51hOQ4/19q+vZe9WapEbBJUoLKKxqpqmtJFjaP+BxYXNZ3HUXZJH8O1FBlwcr
	 E/BcnRM3sYuahiji3/d5N2ciU2SRcVOH4rvfPoD6RCb3SR2DYabOckpGhqOWoE6bT9wOd
	 I99bVIGC9ZQjRpT35Sf4fCokwQHvLeaiaC7uVcOqNWr2kcNp/XBTI6u1fOSHsvozpW3Fs
	 YMbzcgGhkqrgDB66lLvnv7+akgGU94pqycCkLDl467FtauGMdBT2dV6q0vtqv0aBEFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000955;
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
	bh=5kdOJapLum3/jghNXZRCytEuHKO+WCSPM6ELQkQb4v4=;
	b=IGyl32VuMFDThG2NvmJnatenbVOt2FhnqiAj27JCS7Ya8iUZSL2klCodjlubhsAHE/42
	 gg/B6Ul6tks6Mbkmnr1hTiJrWsu2PYEWS8q62Ltnvn0rx/pRMcP8a/xYZbHf/nvoEL5Sy
	 kGEhDf+9W6BdGiOKhgSadRcnkTPPhDZ7gtnX3rXSksdx9POkI0OpcJlcTFOvbW+aI5upd
	 LvjhWO8nbOPRVp1p7zqxKy9C0kgraRRDVWbgn/33/3z472S7/dzAhGN0U+vGS636/JMwh
	 bYuOUi73E2/vr25E0CodUK8EMyx8MOlsvGrcO7YsQmllxxvQl2jFgID0biQ0W+2+B1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=nldwYjZs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021097.outbound.protection.outlook.com [52.101.125.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C29606A6A0;
	Wed, 23 Dec 2026 04:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C29606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=nldwYjZs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bgzea8VUbwegfsHHT/29dGHCCdYJIoLDJjwGH/TUCHfnb2qxvVyDMOMmH6nGP0f2gVLOQqH2T+3+Q6asw8B2+13mDmMS0v5kazngyiGy8aPZchhzJVPlKma9nqFl1NCO994M4uaU9ft3+GQUF2YnSe5YwIkBf7/9v9Ns+ntAzu2XuLKhOu0Ebj6b8DBGjz2V2cIh7lv0s07eWo/A9svj0NqX2tmpkUPzeNMUxN92RZFGxEvbdj9gryEiqiXKTwuffK9zJrP7Mc8dcBc+TmlTbCREsZyWXClRotmig5mtVxSfg7riQ19K/DcHosRS8N+Ygmz2JjPu/HDHyqyPXynBlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5kdOJapLum3/jghNXZRCytEuHKO+WCSPM6ELQkQb4v4=;
 b=x7XqoPo3AoZaO6QBkFNCjsBy271D6WoBVkr/BADEZ0fWy8cuG6Bmco1JL/Kjf9fpEwy3TdKqVWE1woB5H1hzTtD9daoUZB2vN7GGP14gUu9wnvZxEW2plEKS9nPTO/s+U+gVB5G1k/L4it07AwsQ6HZuYDFK3CXh45kyew0x5ocX480THYpZb1WjT23FeirS5GBZEGc4+Zfin2+8uqhCl6NXTOUx4XumWxZQF8CuttLS5bkIj7I9YtMXMlgQGOqC5uBb3y4T1k0Lj5lgiEvny5Q2G7X9mNuoMqbe72vKjj4Iz9Yycr5+r19EQZBqp9wnibONkTUprhPy61hf1/ituQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5kdOJapLum3/jghNXZRCytEuHKO+WCSPM6ELQkQb4v4=;
 b=nldwYjZsvOdgU4VyqLYcBdZHztx/2IQX2J6mHMIjlDH8+zG7ccBjxGC/sgB2RWV26ZXP0k+PZBmUYyJiLGxrfX6L0XyrXE8okDICcnb+vlmt1pGntpXIM5QgArgMjGf58orf0XVGZoXgbYD8/BESZvBpy3Qf2PwbTZtytOciUDk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYVP286MB3728.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:36c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 04:42:30 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 04:42:30 +0000
From: Koichiro Den <den@valinux.co.jp>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Francesco Valla <francesco@valla.it>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Ohad Ben-Cohen <ohad@wizery.com>,
	Loic Pallardy <loic.pallardy@st.com>,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/5] remoteproc: core: Allow pre-registered vring carveouts smaller than a page
Date: Wed, 23 Dec 2026 13:42:09 +0900
Message-ID: <20261223044209.2741220-6-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223044209.2741220-1-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYWP286CA0016.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:178::21) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 96d055fa-088e-4d3d-1ecb-08df60af2702
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|56012099006|22082099003|18002099003|6133799003|10067099003|261022105027099003|261021123027099003|261009223027099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	kABPetM7cfZ4qUuqXEBI2yekgsm8Gs8RZvOwKR2rby7KEYvaGL4hsgKM3te/46Phamsi0mpmb8zEvNNWh3U9iX/PRYDRuiZCmC2loNlavIbI2XUhPEE40ee+/79lbxU17ii06on4xjjd+YcqSJCHrtvNsSc3vQ49K4wFyNUlHbwug4DQ/PB7/fU/lG5dxKEcHIOvmQJXfe9v8ixJbkp6pHN6GpJP7cwfcZthOKzR7Q8PyxC1IO4W6flwNyQW1wHavKfU6genaWtWMGAuRDC7VBmUef25PI0hElEzsv0Y15FdS8A5d7EYzEYnWVktYJbGsA5hg4n2oxOb2kHGXdRsly4BAlcRhZIz8Guj/MG4TdXdyuAvaqB3DVvI4fB0kgOa69c2t8B5vrJnFHDaJ2dCn6FSP7JbIf8yYnSQbnxICrnXrxRZyCbdwAJfvllP+lvP7Lw42KzSma6A4V2Y0rzcKPLr2gTCeX3r/L0fuH35KbmfiWDZYuhryZXNsfywSTRqkY228536YgNGEpjIn7V2D2kVbOAd/2/qb4A2M9YhWFgVzpmUWg/Zz8jyWyHND2hq6ZlfqZLZvDudgMi3EE9BJIIDWirB2mfqy2m8KsrmAaiqjb0HXvPm+T1fX6+4oqfv+5VaPsn0F7nX3SetLlB++lec7lkpmFh8NzIbAU1Jx7Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261022105027099003)(261021123027099003)(261009223027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QFLfj2pcc7JC6qrG0cLftUZL0qIaCgZrobMTjDCw7F5lIWMAEkkvxxrzUUjf?=
 =?us-ascii?Q?PnxyzvgA3pP+/bCO6YISKob+/9ZBCENreJnSgPSW5zw284LEyHg6TmkoSrRR?=
 =?us-ascii?Q?hILqa+8g6fdFW3XmaQdyGMKrQlCX5XkD3FlA+BHw+OIvM789u2x9IvFWENWv?=
 =?us-ascii?Q?agH3Cy8O1gOr1C/klJoA5gMlAhR/hwPkzdNik0tXpp96CsE5wmOHQJpw3C2u?=
 =?us-ascii?Q?XPqBDI+cTQqNXdyB7+XNl00dKLEmBkUEU1e/+d1ZZthlb577DmPt/0Gm/bgz?=
 =?us-ascii?Q?iwNNkKNvDE2oTr0Ua5yKSNdW8M3yfQ+9C303DGYqDwGaUOS1ZxKXcoeNC2sI?=
 =?us-ascii?Q?E5L7cix9Hn6Zd6Kq/OEoyMgnjQDtVQdtey793j0Q60CHuEOyWsFGPCJJYQd/?=
 =?us-ascii?Q?he80soHvzQcp9Dx+UFqrFoijWPFT1aQSs+kp4O23gEatb1QEtnIGo5QbWuTd?=
 =?us-ascii?Q?8M68Q61iJdDb1pV9cY52K/DbZPB+y7k5tplZfeGJVPhVcftl/EVeZW8kbUzG?=
 =?us-ascii?Q?cbqg+fa7CGIiw7clA2kVYdMT0SJ+JYZsSm2OCbEx8sX9bhJbPZRn9+VqquVo?=
 =?us-ascii?Q?kUq+1+qklP4GtZ7wdY6yQIKwJvbKCCYQqXu6GIZRo7NBrybrn+4hkb1mnBCp?=
 =?us-ascii?Q?qeZLnHQkY/RYC2p5cCaMoPSK3N/CjFHC1x6/syc3gGJHmBq8bWpRVhj/G1+S?=
 =?us-ascii?Q?WpOF9nha5YN/J+YLnKwllfN8n+Xitcvzktnw2mb++haLLURRQOp22aK1rCZK?=
 =?us-ascii?Q?SLPqMvInQ5fGWp9roG+IMcX2NwhZccM4YVhO9pYOsZ2uEowI5uEGKqL45J0U?=
 =?us-ascii?Q?9Oh/QhbfZBpY3HVCjUPs+duVkHcM/ZIi6OVbvPLhsMFasY/g1JQz3EeF+OqC?=
 =?us-ascii?Q?OV6XfXoQvnbZfsyeFihNWOyw0zaGa0j4rlukCmLoLQm/mKOaumOTeFgVU309?=
 =?us-ascii?Q?TFnYvml9/Ox0phSt9nq6J9FY/3TFyxoqgfuQ9BKu1vAH2dBzsHNEzPbTYfZc?=
 =?us-ascii?Q?2MUoeEqnNe9hWG8AEHrNWxUXBUMw10IiE0UY0lMovLgvqZsCPWJwhqPgxUX6?=
 =?us-ascii?Q?bGxsm4jm3ukWRZnS7hXzIS9gLB/hgvGM+FOBCffrs9QKaMEc4gqwFsiuQ1Og?=
 =?us-ascii?Q?aa9UWtJdPSLEvvRpf+pwU+ofRoUhXSaw3tAiXYM+avk4IPhkZpfb6ykZaOm7?=
 =?us-ascii?Q?LcpuGwQENiduLHAydKpFnThW6HMoSbhg+RXOIhKzyaHWTi3tjgdDmTcD+2u+?=
 =?us-ascii?Q?8arBHdfGqVfkOo7zyFY0osD0i85m+5QaqcqN1XSACfQ0kEUxvEP6nVEy1iI6?=
 =?us-ascii?Q?RFs01+FT7CNLZvvfXPk9DJm6trRjamgm2Jv7LjzxI7IupahnBs/nN//SDyju?=
 =?us-ascii?Q?Pf3bGZwOB//UAtX5lKc5RW66+fgWpOTE9yCO0afMmpuyvglq8UOu+C2xp7U0?=
 =?us-ascii?Q?EnNHOeTPzpnezi1/26EqkJS5VVtpDmA1+8hf5XlAa3R37BwaNuTGsEv6wUMH?=
 =?us-ascii?Q?QLFwwJfdEVMLIZEwcxqGKUmgLR2WbepxCteUKZL2JetjJFiF5GNUjdUdXYvJ?=
 =?us-ascii?Q?oRG4ZRz5q5/M1T2K9wvCiunyRLKCAbEMuM2uzBKhhR9sVP7MfT24sTLp70cE?=
 =?us-ascii?Q?msoXhzIi5S/UHbGqG20v37u2eCRzecEyPHVJnqxZKbMQ5W5h7DTzl27fpeQs?=
 =?us-ascii?Q?mbL/ywQTCwP8A5QVA/BTkVfdztpEDBsawpwMJ9fDX82qJkSiZkcc1eL/7bkE?=
 =?us-ascii?Q?9dk3IL4dgmUWm3TyKgeCvYbN35Q2/Y9PySOTxtHKEqYnc4qoMLzy?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 96d055fa-088e-4d3d-1ecb-08df60af2702
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 04:42:30.1195
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SqAT70h6mMAvtqblQccaM+Fl6hFMtp8Jf9OK/P7nA3RdE40zPIOXiWwl+dFt1lPEZZyDygVdmHC2lALPcp0GYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYVP286MB3728

rproc_alloc_vring() checks pre-registered carveouts against the
page-rounded vring size. This can cause it to reject a carveout even
when the vring fits.

Rounding up to a page can mask an underestimate by vring_size() when the
vring base is misaligned. Now that rp_find_vq() checks the base
alignment, we can rely on vring_size() to account for the padding before
the used ring.

Round up to a page boundary only when allocating a new carveout.

Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
 drivers/remoteproc/remoteproc_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 75c6dc7ab22f..bdd22da0e96a 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -329,7 +329,7 @@ int rproc_alloc_vring(struct rproc_vdev *rvdev, int i)
 	size_t size;
 
 	/* actual size of vring (in bytes) */
-	size = PAGE_ALIGN(vring_size(rvring->num, rvring->align));
+	size = vring_size(rvring->num, rvring->align);
 
 	rsc = (void *)rproc->table_ptr + rvdev->rsc_offset;
 
@@ -342,7 +342,7 @@ int rproc_alloc_vring(struct rproc_vdev *rvdev, int i)
 	} else {
 		/* Register carveout in list */
 		mem = rproc_mem_entry_init(dev, NULL, 0,
-					   size, rsc->vring[i].da,
+					   PAGE_ALIGN(size), rsc->vring[i].da,
 					   rproc_alloc_carveout,
 					   rproc_release_carveout,
 					   "vdev%dvring%d",
-- 
2.54.0

