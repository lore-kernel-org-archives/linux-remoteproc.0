Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798000953;
	b=HFHKnt46TPJrvLoIRKcFrfEykQ7gFTyRQkTGIIAPN+JecAkoeQAjmDGHQUiMsXo6A5h5
	 UiUUrshNFQcwcRX0G+mTrD4DV5hBP+pWWQFKRMU29Zvb0XAQcoBJi5IS4LZTn/4Jxy3yl
	 T9IjW/IHkReSlT7yHf8xMeOEqJ0Jp16zaUaM9LD9S8Tpy3QFlDddA+WGuWPIrK82mJXN2
	 Mjj07glHvrCG4iwJdI/eaA6Yg2vhI/xDY3SZo+Jdexxk/qE4z0UU/h1+DZELQh1mibCXz
	 smc05SqwYKmOFWu97lHNAIkBOv3u+zR81yMIaXxFm+FW8WmbaHVF4d/d4yt56nCRPDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000953;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mp2epLYz1kLfhfyLCDPsOSfFVlVwEI4+dr/fj1YyP/Y=;
	b=KBVkZUF3w7uhFBDXw6GJvSwgPToQLwGkIqMAzzLAUSQ/vZPEjQD976NaCdCIG1eBDwLL
	 6mjqeH0M5C596/303nOmMuHNw1z4nmPIvffv/uZbDbWRWNduttEsAbdUQBKg0psZ4T51e
	 q3RmGA1n1zumJUlZdXxcTuJ3Y70NtcR0OuSzMWx1c4t2l3dntiWeHHblS0dFYOWQuLXcd
	 zfWPd6ikYXilITQM2WjhegY7jwAI0Ib9/qAS671Fs9DQJBMVSgHtAfsam1/+Qz7/6YhSz
	 SPZelo0+M5RfBEPJorG6opTmjJ/afyqotGwO24d24vpX5AfNy73qQznXegcH00SDLQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=ujndJYLC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.97
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021097.outbound.protection.outlook.com [52.101.125.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAB5606A33E;
	Wed, 23 Dec 2026 04:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BAB5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=ujndJYLC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iNVfOEJZ78npxBXPQj1gsT4K5WuJMQlj19bKkZxZwB5sj63rQuE9ZDxWHdESymYnnD9kY34elj/xW7OKk71CT9gKqlviwD4T+TUvVUsz+DjVSRv3EO4vg/VtzEYREkupWPwsE7lu8Y5KI6U5Uz22rhf4csWV5cDV9/m9mpFyZuDZaVVSo4G21MVp9SXIMSyF46z7cyXatLzPpB4+oMWZqCQ3NbRxe6C/wZohpxfZvlA/usccjjD5CGIIso+2mpwUJ+nj1c9T8fRt1hs512m1J54SJSX4gj0/i1YIXl7KmhuimWYa+OQ/ltyD20vLvIfwwgKkYg6fbAPuf1yyFczlXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mp2epLYz1kLfhfyLCDPsOSfFVlVwEI4+dr/fj1YyP/Y=;
 b=DmME0gGFIb4lv5IDf/PLNVT93B1W4joTxoZ1M2+vL6wUB/1Y+QznRX3m6ef/ZlZRliyRQQpEkVBIgJr95rTXwpEGNRRTciiqFodibYzfElJ0Y7PeTUeo/gRs5g2cApIIwHNce0ufXzupbD8bjFo4myD+vE2omThsVAITOnezxGEpcMf7FbqeS7QKxW2KC0MTVaEuNGzEC45y/oSeZ0gPq9QSwo69zeYilx2vEVI9yvBmLff5bBNX/j1S2qDT+9/BQJVkrIPxsoColJTN+jP09Iol8HNeHsgSjMFbANCCOR8LMPPEHK7iqXdW7l2YIdcouor014xPaV3jqC+m0f0UFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mp2epLYz1kLfhfyLCDPsOSfFVlVwEI4+dr/fj1YyP/Y=;
 b=ujndJYLCn7tOmhl6K6Fdv9KPvXSrXQFRWA9RcVueH0OeIIInlpUmfZY7z6AUUwo6RpARByR1INkYSAhofOYLZc+jrNZS5jutPBt+JaQopHFe9U3jtfRcQcl/TcPFiWs+dqP2T5mIEiIY3jjtayCCOANtH0ZItPTCwjp5kFa+mzk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYVP286MB3728.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:36c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 04:42:25 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 04:42:24 +0000
From: Koichiro Den <den@valinux.co.jp>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Francesco Valla <francesco@valla.it>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Ohad Ben-Cohen <ohad@wizery.com>,
	Loic Pallardy <loic.pallardy@st.com>,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/5] remoteproc: Allow sub-page vring carveouts
Date: Wed, 23 Dec 2026 13:42:04 +0900
Message-ID: <20261223044209.2741220-1-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYWPR01CA0009.jpnprd01.prod.outlook.com
 (2603:1096:400:a9::14) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 2670d7e5-9211-438e-2c66-08df60af23be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|56012099006|18002099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261009223027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	snXYs0KXpQJ+u61nrVUJ+NzjP4hEHM0hmZR10fidsXHyAPVeoeTh0RTyPoMeMACeyjghqKplfgQ+0HrmG5CxAeWoU1lH1E+qJ2lsYnnXQF0sjs7/qprK8c/hKnAJUBPboWzKbtp7M6+3ID+NhOAjcqXpAE1fm7a6qw541vP4oTM8KS/lQQHVgF2s5Gmc6dIFZnSTVDO55Cih5suj1GXe9U/lMdocvYgFYKTRTDgu/Dk56S1j3g/7+iEsli0iHJr7O1nOZuiAdwqtK/9WCU0vomC+Zk761GIau/oSH999OY6ZW3xOpdKvLrBxgP5++wPMDL/QiwAyEZe2XfdHBroi2TC15QLJhFNuW9cfup7DWi6g9s4QrpfJR5PQDIgtPuv2LZd/6uqClGy77smVfpHqD63HN8psUJGU7hL4X8rHYY+b0MnA1eWn/Ha3gYqeS9HUxCw+CiFgtL5K09AfnEo530Lt+aSjY/x9WO9r3D9zD2vwFzE7w+p3J+Edsak8aWIU8AMhSZQ/Hvn95AiJ0CD6oaav93WsLFIWaP56w0PwuDlanFUPdqAu4hmuN9WnZKn3VD4t3tVmzgbzdHI09ji98v59V6yFJXrZQev8UZIyBAFKB0U2hMsUUy1oAQKnXi6k
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(56012099006)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261009223027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?C2psHBXFwjHN+Wt8nZpeZv3tCLNjsexOlw0fgIbKI7n7MmJo49xoDXMxTUrF?=
 =?us-ascii?Q?AIpLROwWvGBQf+CXmkbj5W3hfMsTx0GH602ayiMV6O7sfM8ymfw4PLVw+wv9?=
 =?us-ascii?Q?738HzM/ka7N9AlOfMAq98TtjxI32BuAlpcuQRT4Mm6cUDT83mAHswWLnD/mU?=
 =?us-ascii?Q?9A9OEXG+KBahxKg/TU1RdwLIHHaZir4ltyp2GRXJaboWwGUFWdHHMHSboi3A?=
 =?us-ascii?Q?NmB4KBVPgnHSNpKIFE1gSduwz34ZX51XgGwT+l1BORHXV5yaPB4ZJa0/sbDC?=
 =?us-ascii?Q?ccFZNRLQJMJIvHoIpR9G6K1+re+68xg49QdnJa5a1LpBue4UF2efJatQQJ24?=
 =?us-ascii?Q?ACgNzBxxNXmHm91DG78JDl8pME3mYJ+bUlgIaT5bBjHSvrg/sLzVRmDuxk1/?=
 =?us-ascii?Q?aANR8vdoKeRNn/BW2M/CXjPrSWdaDK9ld9W2t3qv5jgMxs2DKxyHSvkUbW2d?=
 =?us-ascii?Q?fD3F3QEYHaRi8zHFnMtyq/nhNlUZXNzFIixxznm/rnBCKpcPQMBEb+dApn9v?=
 =?us-ascii?Q?/xxe0fWEJxSA5pcw0tC9Ro0k4Fbz1rp8Uu9Xlqz7fvEGLQXNc+TUycdeFsG+?=
 =?us-ascii?Q?iczTtmkfObnc3jpP4g2quPc7QT42P+ZtyVzX3T9VGe4ZHYhD7RI6DRgfY8Et?=
 =?us-ascii?Q?61yrYhkwWSTfEthreeNCkRWy9slz7OlJy7hGVBrXBdHgXihoBmrNb3CgOVl3?=
 =?us-ascii?Q?odhfnoCaNzyj9s83eTHg9zcP20L4TDPbTjFh+8T5mucgh8NNZfvrfy1Y3Jq+?=
 =?us-ascii?Q?YiBsM8MjtP2GgyImHbXRk4TEeXpNSqqXtB3ageZ8qdjRw03XJLiHVV1BZ1F9?=
 =?us-ascii?Q?xAJqk6xARBX6Hi5Z4rvfC5avG//Ib/Z3KaKJH5PnLp9nF6L+tLsAXLImFFR3?=
 =?us-ascii?Q?wzbwmOrvqC5N2sfSOGZ0TjGB1HswRkc0QlYksDi9wV0leM8qbudtPS1KzPK5?=
 =?us-ascii?Q?okT/yg2wbiQgvjjSMMMeTyj2i/F9XR8jaqECT0NHfokUjHqb89ql3QEGNtjz?=
 =?us-ascii?Q?CNKVyKpaJ/2qxlqBPiji1GUOOeAnpr9kaFetGlnMVSGPq1IFtImjRp7eeX0y?=
 =?us-ascii?Q?SprGBLi7+5hZeyvrSO1MreK3Xd/HAXbBrCGZO0pCY+3SxZVsmCq/ho8X5GAY?=
 =?us-ascii?Q?gKiBcj3tKRh4KTvwMF5RsB09X0VRPh5aXx1dvnazYJMzPNsEpuDdBpOp9E2L?=
 =?us-ascii?Q?9pqb73cZsKRbpXlJgZaK0IYqHG+mEOZwbfSAT5gWwtnQKicNh3VKHloaoyrD?=
 =?us-ascii?Q?5Gbh1H2b0v9f7KG7FY1nrfGoZBROijcfY3n3DlhTfrrHz83TaTsUGoV481sR?=
 =?us-ascii?Q?Ib7+3L0sIhFWgQdIDLihduQjRwSWT+gOzp9yYjDOm745IIWUklyQ15FSoYg5?=
 =?us-ascii?Q?CzqqC6LRB2JFqN/wi1AHW0h0vFSNFZUagZ4x1Mncc7PHdNod6Q6fxKALjiuN?=
 =?us-ascii?Q?AHgwhlm5Dyz1BUvjaPkdMpqfF22MmtcFRFJ2wDIfOA7gIozN3ROMNpQNKOWZ?=
 =?us-ascii?Q?0Q5/2xaBerYCbQLVBxWnPL78EyGG6n9iIXQibdq7NXlIrYvNle1NVd9eJx+J?=
 =?us-ascii?Q?/wcAhwwnyOK93l2mIcOpNVgdFwbRYVjgcBITlgzd8ghm0tIOBlNIsicu61kE?=
 =?us-ascii?Q?/YyZ+b9wJKIZi/jyI4d+7W4Bdu9I4DCyLg8I+u3kwnk8CVtDBdX+ioIO3Q9I?=
 =?us-ascii?Q?5pUGkGg2bRjUJS++en1UTDQurEpyp8ViRlzHVGsGs3Bmf/vRXS3PxNuX0DC3?=
 =?us-ascii?Q?NYgV6rGZTMM56yEJVndkh6+xS1Q/ijGNR+KnqAcznMlTgfyZESaj?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 2670d7e5-9211-438e-2c66-08df60af23be
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 04:42:24.7195
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PW/lt0Rgjs1QXDUSzaC8VtwK+uP5F17fY3U4qDit8UidG/Tyyd/HGjJ3iUHXMvGhz1SRO4PQXshNRmfMQzmyTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYVP286MB3728

This RFC patch set proposes allowing remoteproc to use pre-registered
vring carveouts smaller than a page. That helps when the firmware and
the vrings have to fit in the same bank of on-chip SRAM.

Benefit:

  For instance, on STM32MP21x SoCs the Cortex-A35 and Cortex-M33 can
  share the 64 KiB SRAM1 bank. In my setup, each of the two vrings takes
  up 230 bytes (eight descriptors and 16-byte alignment).  Setting aside
  256 bytes per vring instead of a full 4 KiB page saves 7.5 KiB. That
  leaves enough room in SRAM1 for both vrings, the RPMsg buffers and
  Zephyr's code and data.

  In Run2, DDR is in self-refresh. With the vrings and buffers in SRAM1,
  Zephyr on the Cortex-M33 can still send a message over RPMsg and wake
  the Cortex-A35 via IPCC1 (EXTI1 line 59).

About the structure of the patch series:

  Patch #1 checks that the alignment is a power of two, as required by
  patch #3. Patch #2 rejects requests for undeclared vrings so that
  patch #4 can use the device address from the resource table.

  Patch #3 checks the vring base alignment so that vring_size() accounts
  for the padding before the used ring. Rounding up to a page can hide
  an underestimate, but patch #5 drops that rounding for pre-registered
  carveouts.

  Suppose the firmware asks for a 230-byte vring to start 16 bytes into
  a 256-byte carveout. Patch #5 lets Linux accept that request, but
  without patch #4 Linux would still use offset zero.

  I placed patch #3 before patch #4 because the offset requested by the
  firmware can put the vring out of alignment even when the carveout
  itself is aligned. I kept the check separate so we can discuss how it
  affects existing setups.

Open questions:

- rproc_check_carveout_da() takes the offset into account when the
  firmware requests a fixed device address (DA) within a carveout.
  However, rp_find_vq() ignores the offset and writes the carveout base
  back to the resource table in place of the requested DA.

  Patch #4 uses the requested DA. Does anyone happen to know of firmware
  that relies on Linux ignoring the offset?

- Patch #3 requires the vring base to meet both the descriptor alignment
  and the alignment specified by 'align' in the resource table. This
  could rule out layouts that work today.

  Both include/linux/rsc_table.h and the resource table specification
  draft [1] describe 'align' as the alignment between the consumer and
  producer parts of the vring. Neither explicitly requires the vring
  base to meet that alignment.

  However, vring_size() rounds up the used ring offset, whereas
  vring_init() rounds up its address. If the base is misaligned,
  vring_size() can underestimate or overestimate the space needed.
  PAGE_ALIGN() can hide an underestimate. I considered three ways to
  handle this discrepancy.

  (a) Apply the same base alignment check to all vrings (Patch #3).

  (b) Skip the check if the vring starts at the base of the carveout and
      the page-rounded size fits.

  (c) Work out how much space the vring needs at its actual base address
      and check that the kernel virtual address and the DA give the same
      used ring offset.

  Here in RFC v1, I went with (a). Option (b) would keep some existing
  layouts working, but whether we check the base would then depend on
  PAGE_SIZE and the size of the carveout. With (c), we'd either need a
  variant of vring_size() that takes a base address or have to repeat
  part of the calculation in remoteproc.

  Do any platforms rely on layouts that (a) would reject?

I tested the 256-byte carveouts on the STM32MP215F-DK using
next-20261211 with local patches for STM32MP2 remoteproc support, the
SRAM1 layout and IPCC1 wake-up. See [2] for background on upstream
STM32MP2 support. Note the Zephyr firmware requested FW_RSC_ADDR_ANY for
both vrings.

Without the series, Zephyr booted but Linux rejected the first 256-byte
vring carveout. With the series, RPMsg TTY worked and the Cortex-M33
could wake the Cortex-A35 from suspend via IPCC1.

Thanks for taking a look.

Best regards,
Koichiro Den

[1] Arnaud Pouliquen, Resource Table Version 1.0 (first draft),
    section 2.2.5, "virtio ring resource"
    https://lists.openampproject.org/archives/list/openamp-rp@lists.openampproject.org/message/IZPTJH46SLH2VD5EHGBHPZLEDMHPUQP4/attachment/2/resourcetablespecification_V1_draft.pdf#page=11

[2] AFAIU, Arnaud Pouliquen intends to get the remoteproc TEE series
    merged before upstreaming remoteproc support for STM32MP2.
    I'm rather looking forward to that, tbh. :)
    https://lore.kernel.org/all/a7d22663-c96c-45b7-a78a-c24f6adbe818@foss.st.com/


Koichiro Den (5):
  remoteproc: core: Validate vring alignment in the resource table
  remoteproc: virtio: Reject requests for undeclared vrings
  remoteproc: virtio: Validate vring base alignment
  remoteproc: Fix vring placement within pre-registered carveouts
  remoteproc: core: Allow pre-registered vring carveouts smaller than a
    page

 drivers/remoteproc/remoteproc_core.c   | 13 +++++++-----
 drivers/remoteproc/remoteproc_virtio.c | 29 ++++++++++++++++++++++----
 include/linux/remoteproc.h             |  2 +-
 3 files changed, 34 insertions(+), 10 deletions(-)


base-commit: 7ad834322f1d5d4dc923aa6399346b4bfaab19a9
-- 
2.54.0

