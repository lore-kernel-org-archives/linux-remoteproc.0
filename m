Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798000952;
	b=UhFJNMpe3e/KMLUjCkx1h74i53Y+ZhODnH+zqhPzfeBhIZiGSRiFnIpWYO3SGewcKFKd
	 5t4Put+g+XXVfKStfWdydS+m5CfqhblHlY0+6QPbMq0icRUsw7MzVC3kbXSnV7dY33KU1
	 1JVNkkLibBS4MD+hQtRMsG7KlSbUugMX1uESlABT+THH1iTjeVJJkNb6Ajn/z3C1GlVR0
	 6cGo3RxjC1xNKS8S13ohvHO0iAmQ5gBUGZq1sc9AvzQsCLsawDOwGpdgQ27Q+DQUPjRB5
	 kQNFxKQ5xejAqZ5dTMGmDpTXXgLsgqIRNpKD5+KritSSwbvg4YgyGUSgBaOkthVwlOA==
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
	bh=tsBcvp9dALw1lSTWeHZ2tTPUeaVqEFR96//LJy81gg8=;
	b=iVelqKppWxajgaqCkGjDvjrnfNUV7FpYUEUBoW4Zxsyvc641efLmS4sVw/GE6I3qC2+A
	 iV9yIJ1XFVruyDruLHu8AaJTSMD6ELRSiWnynsztmveQgmWA91pH5DraqTppXrbA9CamW
	 CTLqtxrwnbAv7TKM+3+jCzxrOa7GTdhGTBnUWsYSETim1qLGpVlPFCHGTtz0HDzmrLMZt
	 2o67XOV1YNpD2vFSR0dwsUqtI1lFHAyWV/PEKHbaZBT9kdtTlH5AwKM7lJZVbI+PLa7Vp
	 2Ox7p8tkDuJBJStiXxuBK5e39qpc/Xfx7NMYFVPOZgxci/tONQvYNYGOAUMAIGk0zBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=ijGQyJVN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021097.outbound.protection.outlook.com [52.101.125.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C26F606A336;
	Wed, 23 Dec 2026 04:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C26F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=ijGQyJVN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l0uqybcq6BqmspT/FoKLkPRsdjTYFqJbAh3ZXRhMQ/vc5FoELhBzU8+HpPIMGdIkNKB5SzxAcUxz5qLN5MJsFNMoYJVi+0JdmcWzlJTw0RSeBYtme2yTTSUlt8sOqk8DMFBPYorgu1h/h213ED11q7ZBuxLGbls1o5cNg5Az5lE041pndgCpYpItOZN1fxEts7wy5QajnRzlpxIZ9JZo3ni/H2DPDNh89lEnqvntvPkBoAGHnWykvK5TlPyzFkjAtAoC92aNKSBv7jh4suEdBQxhMwE7b8x+bmJB+gpK48SIPLCRJ2Eraf+HV86fL9IzmwvTuG1cq4AsJPv4uu/X0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tsBcvp9dALw1lSTWeHZ2tTPUeaVqEFR96//LJy81gg8=;
 b=AYoK9C2IpX88/aRPyali5TSfdT4yGXriJNjECC92I9z2hn78l/Q286GqbGP7SlDKq9mSMPxveN2CapQ/oDyJ/lCekWsVk0KDgZLV61gftC7S5RKVoKZmSjmmC1fviaWfkhFJFeePKnkq4ELSMwhQ3VdnvHCpfn5Ax1YxP4GkirXOWGiee80JssS3DbnGx15EK9GoWskHJ9PY4ppcQr0f9W/s00MGjwuKvQYQvWT2ZWdAwOpyBoMB4bB56zWGDVBq6nAnaxlHlQRW1c8kFkJPC16uGbQcVuNB1Qsil6qIF91e7AebTBkQWgXSjO2UprkWHdhItzCqiozGIuwN+qS1sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tsBcvp9dALw1lSTWeHZ2tTPUeaVqEFR96//LJy81gg8=;
 b=ijGQyJVNtX6PHT3VWHu+Jucc9z5D7xSE1ojaq/zxC0mggcTcecd+rw/avyy7lAcXQ000e/6Lm00l1UbazZo/PLdrmJJ1PhFns0/nfFecGHMmoK2JvO+afyxQzWu85+bpcpClueFcPAb2soz3oOB8muPxTzGnxjR71XLUSkBBaBU=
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
Subject: [RFC PATCH 2/5] remoteproc: virtio: Reject requests for undeclared vrings
Date: Wed, 23 Dec 2026 13:42:06 +0900
Message-ID: <20261223044209.2741220-3-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223044209.2741220-1-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P286CA0081.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d::13) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 895d93a1-d96a-4fa0-70cc-08df60af2512
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|56012099006|22082099003|18002099003|10067099003|261022075727099003|261022113327099003|261022105027099003|261021123027099003|261009223027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	CCM1ZhY+SKINKZ5k1s4X0qF04dGlVf3I3lq7ziIqRG+3t/h9PThOBckXkxhyfNo2GiU8LS/67kIOLKG53SJ14HLLP6MI/lWo2ENU55ZIvNYgU3B+Xw67LGmTi0xUW0NYYCqfQMnUx/Q6txF4D/y6imitg5fD86OTqpWFTPIHdFlN6yRDaQpxPNSFWiFviF6BOEdgtL6NDtjbAQhMkOupUBms1FyBKXQp7lYqalF9X7ICBMCBr1I5gvKmBRTxhcQd1bkzNzKFm2+OXg2E6sEK1nnR+Xhm/3x352o9sqnB9UM7B7xXY4IU7m9mBv1+r4nUo7AeTFhgWz9cewVefGiEoOg8JQzcivkEvpweUjlXx3Z6Bph4xUjQmsolr7AMeo4V4u2hvewdjmIguhBeLGnpolSa2zzwwGbra75xUUm23vRBCUnqEW4AGQQwc+Pby2uQk5OjYWRFPGrjGR3cUrZqQCLaKStoVfiKhqrCbkF9jl+csbmPbItHJZh2n/aIjUuDImF33YGYlzD/tKWCGLmeYn0F6Ue6FJKf4wVsrOw+nU1EJsmSccPo+QceObDkQ4+daOtN1ctLdWC2bOQl/9CvK8yVuYu012D1xEiDvvBAF3ZG2WoTnU7yUc8SD0R2gC7l
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(56012099006)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021123027099003)(261009223027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QkzTe4xpPczui/z6lUXD+SisAWZYCbVoCHerc5qdY8El9MQpQ8IdS5bVF24p?=
 =?us-ascii?Q?j5NYOqevXBJ2Dx4GuXntdt+jBo3diLsjmoDkZfeJYVm4q32feYhYC/4JxC9/?=
 =?us-ascii?Q?ACd0yI2UZ9FKjcpBWXgTF1ghXbqb+f1Yk+SNB6zUx2pcrFvnawEEqE4ixDgy?=
 =?us-ascii?Q?NnNY7RoIZOtRTPCtxYZjGFQu08e8IUgw5LxVIRDFN39nD66uJnzKN7+U5PYa?=
 =?us-ascii?Q?xf7D6O0vsgfw/SPTtBbdCfJFaImmlvFYg6DZTth9rwlIjwcFHvY30qhkeyga?=
 =?us-ascii?Q?1fslANOJyYvBt6fTOgRQWbW0WtxtkN/62R5/J0Fn+c8ZXD2tMzUaV7J3X5Cb?=
 =?us-ascii?Q?Rpyh4oJ3yD56P3AeToqg9/tjpB8B/1+GRh7rpLbXKOnZJRYQSDIa32slPhAq?=
 =?us-ascii?Q?uUAr7ZrqOdzfdJg5J57//p2cEJ9PZ8s8c2+JZR1OiK0nSY3wqN9wermcD4bC?=
 =?us-ascii?Q?Ao5TBj/fah0Oq9iOq5JUzDGr/Ff5z9E04fpwagiU9l4WJpBrPdAwYVpwYJFg?=
 =?us-ascii?Q?Cd2T7VacIRlfYiWN0GUuHd12Vyf0sOzrp6dA/mgsyRLnotQBNJSgWm9Q9pn1?=
 =?us-ascii?Q?XT1W0Uw+NrCxtaoprlsPjNyn7W2rM1vhbIxVnVB1pMjMO2MB/4zq7L/T6EKm?=
 =?us-ascii?Q?rzS47fxDvtqHlViRLgEAVcrvcZ3NjjlNp17UhJKM3SwkxVV4q7tn6Uan2Kqz?=
 =?us-ascii?Q?O6Erey4fO9peQhtZJnPZXejO9ois0b2BAzKwCjOoOQk4/ednAhUt3/diWwax?=
 =?us-ascii?Q?SINfoLLYS0IVIbRC5X/2En3/zr2N0QY6SPtExlIQwnqZJsdvd48AjrrXtfNi?=
 =?us-ascii?Q?/vsx4wSdJeUM7A6cuDMgGsCVExe3LBFg/4KtHgTvK8x6Bv3obpBw5O5Qqqn8?=
 =?us-ascii?Q?F2Sc1YBnEGQmRypSR4fbTiM865h3liaUpnQL8APaZp1fKx+w5ItNg3ZHXbMk?=
 =?us-ascii?Q?nOgDT3lrggxOT1ntTm3J54bIHCfNc5VtZR8bUD5w8V9SM/5Dhc47Hgn5A2vS?=
 =?us-ascii?Q?a4qOAZSgOTcI/5U67Flb82ENA1IXant2ayU1fgba9wA5wUUYoVZInLFJHcgI?=
 =?us-ascii?Q?WIF+sLnMFXfl3MrI3n8cUdoNi7RVTt1U1+ClidRBSW4lqZICNWgu+cJuaWy+?=
 =?us-ascii?Q?anAQsXtyM/Kt8lh+iZVAm6UptAYO1jSskRlIMolYIweT1+YWzwmY/PztVP20?=
 =?us-ascii?Q?z3SMQga+G2reDPnhG2cmjP3tI452tp2GVfWI8nTY6xrzDCbk01caFCNj3yQH?=
 =?us-ascii?Q?j91X9yRpBTPukDhVnZ0VuP7OoZ2kzHpifeJwmKYCJyQDcp5GHxtXy4yFlBq8?=
 =?us-ascii?Q?TqdMw3qKBKHMwpi5xe9ybizPA2blA6v1pmj4FLMSdI9we4gx0XCthA5z2lpm?=
 =?us-ascii?Q?iGkzL3HAGRaF1islAU5ef97HHFV5wtRmwnmwmzknwA3/gxXkEc+khSAJcXMB?=
 =?us-ascii?Q?R8ljbu2lPnCsOg2ifOf+ASRVj9aVLC36l38exOBqpxNWuK5MtqQmD5nwPZ3f?=
 =?us-ascii?Q?6Ag9TWI0v4lN2y1roM4a2BnoicgSE7UuyfpoG1l+GK+5qXrKZajzp9hbAHJb?=
 =?us-ascii?Q?GLRUsbq0NBe+AYRMv3/NJsf71TvQyi81SzhA3l0YMT1RJqIJ/hsJahdeWCxr?=
 =?us-ascii?Q?LU91Tc5NdbjaFkAx6ZE32kBjbJZBa2WlM6S48UUG35OD1Rm1jYKeUaYdRCx6?=
 =?us-ascii?Q?Z0tlkVH58QJFKDN/VArVXV1nlXJ8R95h0n2InN6hmonzltFxqrUqepOTxCAA?=
 =?us-ascii?Q?b+nndFAT2lWcKTGqjvYCuEr65Zj8J9d0PXXjktT7XAelcc3WkPLE?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 895d93a1-d96a-4fa0-70cc-08df60af2512
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 04:42:26.8908
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0GkrmTnKBGnhwyf/YhJnHfFolT75cY/cpLZyfSzONllrkd8CHZaT8nuGd+qCu7DAtVleeT6OpdErzFwSkGp6MQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYVP286MB3728

rpmsg_probe() requests two virtqueues even if the firmware declares only
one vring. Since rvdev->vring has two entries, the second request still
passes the array bounds check in rp_find_vq(). If a pre-registered
carveout for the second vring has a valid kernel virtual address
(ie. mem->va != NULL), rp_find_vq() proceeds with an unparsed entry.

rproc_parse_vring() only runs for declared vrings, so the second
entry has neither a queue size nor an alignment.

Simply reject requests for unparsed vrings in rp_find_vq().

Fixes: 7a186941626d ("remoteproc: remove the single rpmsg vdev limitation")
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Patch #3 of Francesco Valla's RFC v2 [1] also rejects requests for
undeclared vrings. I'll drop this patch if his goes in first.

[1] https://lore.kernel.org/all/20261102-remoteproc_virtio_map-v2-3-26b300e01c62@valla.it/

 drivers/remoteproc/remoteproc_virtio.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/remoteproc_virtio.c b/drivers/remoteproc/remoteproc_virtio.c
index 16c48ed45b48..faebd7b5f150 100644
--- a/drivers/remoteproc/remoteproc_virtio.c
+++ b/drivers/remoteproc/remoteproc_virtio.c
@@ -131,8 +131,12 @@ static struct virtqueue *rp_find_vq(struct virtio_device *vdev,
 	void *addr;
 	int num, size;
 
-	/* we're temporarily limited to two virtqueues per rvdev */
-	if (id >= ARRAY_SIZE(rvdev->vring))
+	/*
+	 * We're temporarily limited to two virtqueues per rvdev.
+	 * If the firmware declares fewer vrings, num remains zero
+	 * for the unused entries.
+	 */
+	if (id >= ARRAY_SIZE(rvdev->vring) || !rvdev->vring[id].num)
 		return ERR_PTR(-EINVAL);
 
 	if (!name)
-- 
2.54.0

