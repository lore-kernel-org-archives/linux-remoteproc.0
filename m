Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798000954;
	b=ZGQHotiBHh/gW+4QA0gCU/UoL2gwMWYg8aQGyIcPjbtZw8cjlb+MfpnRa0CoLWkr+Jf3
	 s2A/Gnp+T9liwh4unhVQTJoLTMYSSkX3v4m/2XL+Pe+VpTMYUIHMqxIAjR0413laz0Rsj
	 7e8WBFimfi9JhJsK5lUA5BcUvUqvg3mURK0AuoFk24bMy7WyZDRXyN8EXEX07RQfUemgB
	 rgJVnft25EV3kOx8V4czKCxYGMPcGOVb0FJyR2eVj1xFyXhXGki+S8EkKmNYECFJzDBnV
	 7t0tPBSpkcJg2dkbyQWYQ5vHJr1giO+8959E8zw+ooPtWuYdWEJWE75ka6lN4t741Zw==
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
	bh=5f2iapPDYthm3ga2VprTHI3+XJ5WaAVHGy8q9cvHH1s=;
	b=BcvYBSC1HudX1ldlaXmVMTiSitoT+dsZ1mvA+vtb1j0N5GQP5rKcWAkXIFsJFWnFuEUE
	 muKEq/ldzPsyA6+U/QK5BXFCXgRdTqie2rvtp8Wq7boqj8Qy95yaDqnDVb8/E5fAKfs62
	 ugUpuz5ZILlipKvMVZJfh5GDVa5q9FAznaXbQQNbqw420bVgAcbG3UCQzZ8Vhuf/SEw/S
	 7wtZyMpm0zyadTFUe069JZ2jMHS31TItBd3l1rSi3v1+/Q+5hSeDsLb3yW1FHu6F/OgjP
	 n0YcEd3GyKYcBXdAf5ZxZacaJd7fFSbZ4XZTXj1bx9nkEoZpFMGt9KfgX8hu8zNBNHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=SGLG6SSn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021097.outbound.protection.outlook.com [52.101.125.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C56606A68C;
	Wed, 23 Dec 2026 04:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C56606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=SGLG6SSn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zEPjFhFRXxXxf76ygMP4Ddb+hNWaPfI3PUzBQnhno0dgSyX5kV9f8XjyVDKe1wj0N968V0L2wQiZHdgZJJwQoIHSx4YuJcpLFugy/41RIu4S3lXi9jjz6vYllfd/STiyBocLCjcY3qY8RaME3B3I3Mi585FNsoTIktLUEUj6tdzP5pt2kK9WeITz8TQ/Eh/C6PWTP7c137cL6Va0he9Idf6C6VxJ/g+yB9o8a0MKqJTK5tskQlpauqfDPhTG/Fax5bt0BNxK03FKp8qPsho8ymHpgZ0AWuCOJ9u4ATZk0qJldWdP8owrlDoZ/U5BzUhYbP6V3anBZMYd6+1L1QW/Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5f2iapPDYthm3ga2VprTHI3+XJ5WaAVHGy8q9cvHH1s=;
 b=OsPkuVSEUSqDDdjOJSbdYy80jFCB222S8832HBTvy2r+YfCFC3Gnr97Ia3q+uxvC88I4NmZppq2WO/Muhe2zyO+Ie7YgcRW1Xc6SC/pAkeSZcCkIBgEYY3GnwwpDb614fRkuhLue0MGXK7HyrzmxZrlMwAGEgiW3QgffIwLWxr+97vcuMM6U81PgA3nG8dGcdHCff3UGHDiuDQ5w1/ovRgzqKGcMiupcNkr9iXi7+r6nwuW+RiawKJi8+rbhCLctv03OgabcdvDTEq2L73FbKU3PSdlHPM6B8fwXU6OJpb5J7wzrhsMZ4EK/4kJEBOUGAeUfLljTK43BHVwokbKhLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5f2iapPDYthm3ga2VprTHI3+XJ5WaAVHGy8q9cvHH1s=;
 b=SGLG6SSnnm8Lhi+RD4vbliE07Z40/jNnL/GjyJAN5dQ8Imst+Dw6eZ53nUU2CuOyPrTbJ8W7L4nMmcYQBriOjkkSWlh3wNVTWxiHsilNI2/k7J/e9hzu5FngQZMTLnS+IjxC2nxsf6xpMBPPWYFEWNxsNMOTDOGxQJHhoyLT3X4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYVP286MB3728.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:36c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 04:42:29 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 04:42:29 +0000
From: Koichiro Den <den@valinux.co.jp>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Francesco Valla <francesco@valla.it>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Ohad Ben-Cohen <ohad@wizery.com>,
	Loic Pallardy <loic.pallardy@st.com>,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/5] remoteproc: Fix vring placement within pre-registered carveouts
Date: Wed, 23 Dec 2026 13:42:08 +0900
Message-ID: <20261223044209.2741220-5-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223044209.2741220-1-den@valinux.co.jp>
References: <20261223044209.2741220-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYWP286CA0010.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:178::19) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: d0c4a559-5b39-46a5-5953-08df60af2642
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|56012099006|22082099003|18002099003|10067099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	I8IIRhXhQ+MUOL41IJwaoW3gQ6EHbFudFS1rjqamo+YtWeM7f9jNusO6w4iYKFJYevy2+Y3DJiFJrmYSckp/ZL2S3OCmsgz8b5PXWhzunyapIw4oxqZXPyMjXyEoqZzGGwiEs/l9HnI12mIG48WLIGgL+SrIvvuyhim5ssFVQsvP3BHrf5h/LdK8ozWqoz9qSvfwHdzcdLq3mrj9ZZfm/P6kTj8/sJ3KgBK21JKeLbaickq8GCLQIUTLywddDHbeCVS+HjIe0xs8Nd712uEXgWcSkxzJoD+fsbtkMbzMKthaaoBu/LDnm5Uf/1aWxBBDPQcVtnL3c33a2uhdDpFiaOjpbgIBbjETZGf1TU0ZYymlCP/4Tj+iI8pkV3UJt5VpcQHkZ7FPECtwUIm04s6Wdt9IWSRpS2UyyqGPkVlb7wkhVg+zXa43ZXIJOqr9eVRI+NypQ2F2KSfW3M9OkYjWFxnueKkmaxe5912ln//VAFWBPCZqBxH5ZDgnZr7yUA6ICeTGkqbz0yBWbl2iSYfAAsnTl1kN86e7tCur049QqE6O782Geby89fjqFDEZji9RHZ2+r4n2NV8ejodR/9vJQh2kAF/bN1ZfqIX8BsukqtIuia2SSAAi6afrOxPrE5mcJUgGT38mSfu1gCFbsVEcxRqt1BtfLrJBmUp+JITWTbA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(56012099006)(22082099003)(18002099003)(10067099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4EzkED8DYyC8jJ7oUR4BB5P8i+oynj/fBa6/1B7ja4XyEmTbKkPT6D673XJ9?=
 =?us-ascii?Q?X4Chvo7Td6n7VJEYYpOEVcCXJh1dTgyoYO9xVfFFlUe7z4RZZ2btkPcg+j7w?=
 =?us-ascii?Q?VBhwcThwytx8AqufrJSqI1dX6fiFDZN3C7Rn6rKFOltwspqA24F39WAVcdUv?=
 =?us-ascii?Q?y31uY5fjMmDLzCemeGo6d6qiKHO/OUEV5wFd/pDtYeJSgpw5nVQDCCmAg4La?=
 =?us-ascii?Q?IOHsKWW9Y7T/oBUSTS2aGr8I9eQYjoC4zQdxaSmfQ3PwGRE2ie5alb73FZ6z?=
 =?us-ascii?Q?VoLZDWNmUycUYuS61kpGOR2IWxeNSTz/hRHnSvFZzas3JPwRScuUug0jZaFk?=
 =?us-ascii?Q?gP89aqHB2ZB7Ip8DQ2rOcl2VF38+FPgjPnFcs4TubOnumKKRDITGMYk1RY+M?=
 =?us-ascii?Q?6D31bW5Bv+/79m2Ci2BH11fJnEwB3azQ50WTBBxV87vIwk/5OJ+EfH9Px7c6?=
 =?us-ascii?Q?Qv4qpyTyvaHcGoj2OjGYW1PHu3+SBIc5/TAw7+dWVfmip0hDd2iy9pFvsIR8?=
 =?us-ascii?Q?EJZwfymJfsVMSPPI0Wz6EQu05QIA6/Tv8h3B1v8Laz5tN1R4Dx2Lv1i8Inkx?=
 =?us-ascii?Q?a/3PBeNCKOiYf+qMGZqdJHIY15BYNrGqVg/pMYzliqu5ccCm8WgyM0JUJSQI?=
 =?us-ascii?Q?bL04PtHB5WCE4NdUs5rkLNJiBWnsKqZQs+Y2bKSM5VA04uBlpbAoBO4q95o/?=
 =?us-ascii?Q?4G0nEC98Fwb7Cx2Z7EN4ulYucDbayA0hCQaxeP3TWxBCL1DXNi0XddcMM0WP?=
 =?us-ascii?Q?yP4W5O05yahVadYF4nMKT9T7HFypCbpPJeSh+dUxJ/wBpwH5ebntUM8FWApm?=
 =?us-ascii?Q?KLe7icDJ7kM0BB13c2vk9auIJ7ekGaasXaBt8MW6ccJCUc3ciZ0yTpbnXACp?=
 =?us-ascii?Q?k0P+ngTR4hyx9tT35GeeaR2zY2FWsXk4stwC9fYnzb/Y/6jlSeNf9bTqU/QA?=
 =?us-ascii?Q?uJHjuf/8w9qqTnkahUXApMDY8+f65VbOw/EbDOJT5dcUdrt7C4bJxTt1LK0i?=
 =?us-ascii?Q?M/AyuMEwFQMaxCWvFaoyIVwvboEaMbpdql7bD5VSqQSXc3AKCDeF87QkjLha?=
 =?us-ascii?Q?Lawbs/V4xq/zUUXoe7ebs3D+MRLPe1kz2KDxna06phfSmBPCderkbnPEmOQo?=
 =?us-ascii?Q?50TGihTyihD54IK3km5ZsyE/KqdEJgZxmtZ6UMc5CAu3+28eb0X54KKx6rIM?=
 =?us-ascii?Q?4W/c0O7TTtyPFrbqq74B6SeVC6ZgJ7kEiCjPZi2lHSotOcuIvjxJAORnVU6g?=
 =?us-ascii?Q?2u6Y2R+QDTt9CuxED8384mvNYyz3pMErQIbMlSw2uSEmkOjhOK5nZURL70Q8?=
 =?us-ascii?Q?AS8yFEZCqxhidF5ZT79LvSpqkwl14+usewjGJsuv17DJYvSdh76Y6wQkFxmu?=
 =?us-ascii?Q?8sYSBx5GE9y6Doh9T67hXK1+Qqicta0ZU4ClZg4nKEGOZ/UP4AkB2FsiKd6f?=
 =?us-ascii?Q?SMdHaqxXhnX7IS+HQ4i1tX7EWvG+TJsHHDwcHROmTUGtygFN/YnNZ5vHd/fZ?=
 =?us-ascii?Q?CfvklEkD2e4kdaEuoilIKsMuJ4anLsBf9FzDEXZFGZ9A3iW3AoPMOXAQ4D32?=
 =?us-ascii?Q?cGLic141xAEYebSba7yN+mBsrGO3qe2FEBvesks4zo8BHuyWe3yOGhUlz4tp?=
 =?us-ascii?Q?3YIG/LJ01wv0ZEBxqpDcdE+Bla5E/P+ICBztxDcZzGY11Cr5uw7X1qkGnQrp?=
 =?us-ascii?Q?DdBE+IuQlA0xSh7AUXJPoJlGsWHA2ON5rj90//kQEvc2jYvvz5JlyVlD24Zm?=
 =?us-ascii?Q?9+2NQxiZboI9RpDXo0Jf7xHEh061Ro1v00JC6jZGGK//G3YNVk6u?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: d0c4a559-5b39-46a5-5953-08df60af2642
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 04:42:28.9462
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eKeH2LgIKUvblLnf5Q9uaLCqGsKeOZcGMQowGd/7cjVRrhsi0GZwPaJPrNkZO2oHb/TgNCPcJ4/4HY68UpoRzg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYVP286MB3728

When the firmware requests a vring at an offset into a pre-registered
carveout, rproc_check_carveout_da() checks that the vring fits there.
However, rp_find_vq() ignores the offset, sets up the vring at the start
of the carveout and writes that address back to the resource table.

If the firmware uses the requested address directly, Linux and the
firmware will access the vring at different offsets.

Use the requested device address and apply the corresponding offset to
the kernel mapping. Keep using the carveout base for FW_RSC_ADDR_ANY.

Fixes: c6aed238b7a9 ("remoteproc: modify vring allocation to rely on centralized carveout allocator")
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
 drivers/remoteproc/remoteproc_core.c   | 1 +
 drivers/remoteproc/remoteproc_virtio.c | 4 ++--
 include/linux/remoteproc.h             | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 8ff4cb50bf2b..75c6dc7ab22f 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -397,6 +397,7 @@ rproc_parse_vring(struct rproc_vdev *rvdev, struct fw_rsc_vdev *rsc, int i)
 		return -EINVAL;
 	}
 
+	rvring->da = vring->da;
 	rvring->num = vring->num;
 	rvring->align = vring->align;
 	rvring->rvdev = rvdev;
diff --git a/drivers/remoteproc/remoteproc_virtio.c b/drivers/remoteproc/remoteproc_virtio.c
index ebca12bdb1fb..46f3e038e463 100644
--- a/drivers/remoteproc/remoteproc_virtio.c
+++ b/drivers/remoteproc/remoteproc_virtio.c
@@ -153,8 +153,8 @@ static struct virtqueue *rp_find_vq(struct virtio_device *vdev,
 		return ERR_PTR(-ENOMEM);
 
 	rvring = &rvdev->vring[id];
-	da = mem->da;
-	addr = mem->va;
+	da = rvring->da == FW_RSC_ADDR_ANY ? mem->da : rvring->da;
+	addr = mem->va + (da - mem->da);
 	num = rvring->num;
 
 	/*
diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
index d8a2eb3eb4d8..94bb1ac97b6a 100644
--- a/include/linux/remoteproc.h
+++ b/include/linux/remoteproc.h
@@ -335,7 +335,7 @@ struct rproc_subdev {
  * struct rproc_vring - remoteproc vring state
  * @va:	virtual address
  * @num: vring size
- * @da: device address
+ * @da: device address requested by the firmware or FW_RSC_ADDR_ANY
  * @align: vring alignment
  * @notifyid: rproc-specific unique vring index
  * @rvdev: remote vdev
-- 
2.54.0

