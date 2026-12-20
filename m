Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760842;
	b=YGxFMeiaHg7IIB922Yg6T5xHfS86lRejllw3GRFt770rKfxQDpyav6nX6xWFeMQg/mIV
	 //CWKzd+7or4c2by6VdQhykaTqJGYqPmqeXsYnIxyHAQ+brQLShOcb+OsQBnMcxDAMaib
	 xbwAzzFFV908W+7sg89HktdqWSGG6N2hF3Tb6E45YphhlvPNPYzmC/gmQLVoXiiJj/Dmv
	 AFC12xn2r/XnnosZaLgk8cb2W5ubo3ZxdIhiX9GsPtuEOIg0zMBDSLTbQH4dhywpFVhjC
	 w90Je57WovFc5scqbJeNpEsUtToecm94PpJJ56iR9w08lCzlIL3NJLcZcb/3C8ncNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760842;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=pndq4GYykSCbph5SRukGCmfA7wKolxsYqxIgXJVt/Ts=;
	b=aWi34msX7drhrcdXYXvIprqQrMgXY/73yMUpu9DOQaQYTwG8ICgJWxlJjuNWRM2vwKm1
	 70BuftHkg611BtBWXLQA45BhyIwMrzN3c+7nGPm1DpT5xF9IIW7lHZBWntbdObOmjzN8G
	 nb76K28w18LSbcvbnJtGndNyZXHC1vncNLVFI65xsGm8TqgPYQH5bWzlfXnKBmwYnuyLr
	 1bZAsnA59YDt3uvE4+xU3sRArV4MM/od/5wBo5YlFHHWo/6rdYqoRGhu45Q07Q7Ff/Rgu
	 gTK4ulNYqlQOHwQlZrZUYWJSVkANZaHlfY+j69uFtKg5psx+sLl3Tl7OUZAZ2j9BTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XdF5peB1;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED14606A339;
	Sun, 20 Dec 2026 10:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED14606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XdF5peB1
X-UUID: 326413a0fc5c11f1b9cf3d4034dccee2-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:To:From; bh=pndq4GYykSCbph5SRukGCmfA7wKolxsYqxIgXJVt/Ts=;
	b=XdF5peB1wtLbcJqb92Ee+qrfyd7haAGhfnCMKrm60M1Mw+mCCh0uZZqpSX+Ng/tj+5drWywRPRhSjDDA8z/clLa+fu/IfvMzP/2ckz1DWmpdtdvODlmKly1/J/Gs6aAYEC1RAZYBuCV06735DotE7hBB9d8tCjdHsVPD6CjX5kA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:da7c557d-ff66-4efc-a0fa-5283930ac5fd,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:71efaa54-9102-4070-9a67-1b2d072c6e82,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:2,IP:nil,URL:99|1,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 326413a0fc5c11f1b9cf3d4034dccee2-20261220
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1762172525; Sun, 20 Dec 2026 18:00:33 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:32 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:30 +0800
From: Kyrie Wu <kyrie.wu@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Sakari Ailus
	<sakari.ailus@linux.intel.com>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen
	<andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>, Houlong Wei
	<houlong.wei@mediatek.com>, Nathan Chancellor <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, Kyrie Wu <kyrie.wu@mediatek.com>, "Hans
 Verkuil" <hverkuil+cisco@kernel.org>, Sebastian Fricke
	<sebastian.fricke@collabora.com>, Guangshuo Li <lgs201920130244@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>, Haoxiang Li
	<lihaoxiang@isrc.iscas.ac.cn>, Qianfeng Rong <rongqianfeng@vivo.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Alexandre Courbot
	<acourbot@chromium.org>, Xiaoyong Lu <xiaoyong.lu@mediatek.com>, George Sun
	<george.sun@mediatek.com>, <linux-remoteproc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-media@vger.kernel.org>,
	<llvm@lists.linux.dev>
Subject: [PATCH 00/34] media: mediatek: harden stateless decoder handling
Date: Sun, 20 Dec 2026 17:59:54 +0800
Message-ID: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N

The stateless decoder uses separate LAT and CORE work and keeps firmware
and media-request callbacks across several lifetime boundaries. This
series validates format, geometry, and buffer inputs. It completes
requests on CORE errors and serializes firmware callbacks with
instance and device teardown.

The main changes are in the MediaTek vcodec driver. The VCP and VPU
provider patches synchronize unregister with callbacks. The media
controller patches keep the callback owner alive and finish request
bookkeeping before the driver can free its request and media device.

The integration tree built and linked on arm64 with Clang 20 and W=1.
That configuration enables VPU, SCP, and VCP firmware support.

The series passed 144 hardware decoder performance cases across H.264,
HEVC, VP9, and AV1. In CtsMediaV2TestCases, simple decode, adaptive
playback, and both maximum concurrent-instance tests passed on each of
the four decoders.

The final results from 10 video decode CTS groups were 1,710 passed,
0 failed, and 800 skipped by test assumptions. Two groups were rerun
after a CTS process crash and an ADB disconnect.

The 38 prerequisites are based on the public series below. Apply VCP
remoteproc support and the decoder binding fix before MT8196 decoder
support, followed by MT8196 encoder support and MT8189 vcodec support.
The prerequisite-patch-id trailers identify the versions used for the
build and integration tests. The integration versions include rebases
and the VCP mailbox slot-count correction.

MediaTek VCP remoteproc support
  https://lore.kernel.org/all/20260427111446.22955-1-xiangzhi.tang@mediatek.com/
MediaTek decoder binding fix
  https://lore.kernel.org/all/20261019212431.4109371-1-robh@kernel.org/
MT8196 decoder v11
  https://patchwork.linuxtv.org/project/linux-media/cover/20261219093423.2468448-1-kyrie.wu@mediatek.com/
MT8196 encoder v8
  https://lore.kernel.org/linux-media/20260914073423.16131-1-irui.wang@mediatek.com/
MT8189 vcodec v14
  https://patchwork.linuxtv.org/project/linux-media/cover/20261220091337.2622229-1-kyrie.wu@mediatek.com/

Changes by patch

 01. Match decoder fourccs to the OUTPUT or CAPTURE queue type.
 02. Reject busy S_FMT requests before changing decoder state.
 03. Complete AV1 and VP9 requests on CORE errors and honor the AV1
     completion handoff to CORE.
 04. Recheck CAPTURE plane counts, offsets, and capacity at decode time.
 05. Validate AV1 tile coordinates, bitstream ranges, and DMA bit counts.
 06. Bound AV1 coded and upscaled dimensions by the CAPTURE geometry.
 07. Check VP9 frame dimensions before LAT setup and again in CORE.
 08. Check HEVC SPS dimensions against the configured CAPTURE geometry.
 09. Reject VP9 references with stale dimensions or insufficient capacity.
 10. Validate H.264 SPS macroblock and map-unit dimensions on all paths.
 11. Clear H.264 DPB descriptors and reject missing active references.
 12. Join CORE work before freeing queue buffers and frame data.
 13. Drain CORE before replacing VP9 motion-vector and segmentation buffers.
 14. Drain CORE before replacing H.264 and HEVC motion-vector buffers.
 15. Free partial H.264 and HEVC motion-vector allocations and retry.
 16. Clear single-core H.264 motion-vector buffers and DMA slots on failure.
 17. Keep H.264 request completion in CORE after the LAT handoff.
 18. Initialize stateless H.264, HEVC, and VP8 DEC_START payloads.
 19. Validate decoder IPI acknowledgements and serialize command results
     per decoder instance.
 20. Protect decoder IPI contexts through callback completion.
 21. Serialize VCP IPC callback unregister with in-flight receive callbacks.
 22. Synchronize VPU IPI and watchdog callback unregister with execution.
 23. Separate last-close firmware release from final provider teardown.
 24. Unregister SCP IPIs before shutdown and retain the provider for reopen.
 25. Remove VPU callbacks before dropping the provider at final teardown.
 26. Validate VCP receive lengths and drain receive state on final teardown.
 27. Serialize debugfs instance publication and removal with readers.
 28. Keep debugfs output offsets within the allocated buffer.
 29. Hold the debugfs lock through output sizing and traversal.
 30. Pin the media request callback module until the free callback returns.
 31. Finish media request bookkeeping before invoking the driver free hook.
 32. Retain decoder state across removal and flush per-instance CORE work
     on ordinary close.
 33. Serialize hardware child publication and removal with parent shutdown.
 34. Retain decoder state across media requests and media devnode release.

---
 drivers/firmware/mtk-vcp-ipc.c                     |  55 ++-
 drivers/media/mc/mc-device.c                       |   9 +-
 drivers/media/mc/mc-request.c                      |  22 +-
 .../mediatek/vcodec/common/mtk_vcodec_dbgfs.c      | 105 +++---
 .../mediatek/vcodec/common/mtk_vcodec_dbgfs.h      |   2 +-
 .../mediatek/vcodec/common/mtk_vcodec_fw.c         |  68 +++-
 .../mediatek/vcodec/common/mtk_vcodec_fw.h         |   2 +
 .../mediatek/vcodec/common/mtk_vcodec_fw_priv.h    |   9 +
 .../mediatek/vcodec/common/mtk_vcodec_fw_scp.c     |  30 +-
 .../mediatek/vcodec/common/mtk_vcodec_fw_vcp.c     | 123 ++++---
 .../mediatek/vcodec/common/mtk_vcodec_fw_vpu.c     |  43 ++-
 .../mediatek/vcodec/decoder/mtk_vcodec_dec.c       |  43 ++-
 .../mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c   | 381 +++++++++++++--------
 .../mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h   |  22 ++
 .../mediatek/vcodec/decoder/mtk_vcodec_dec_hw.c    | 107 +++---
 .../vcodec/decoder/mtk_vcodec_dec_stateless.c      |  36 +-
 .../vcodec/decoder/vdec/vdec_av1_req_lat_if.c      |  29 +-
 .../vcodec/decoder/vdec/vdec_h264_req_common.c     |  16 +-
 .../vcodec/decoder/vdec/vdec_h264_req_common.h     |  18 +-
 .../vcodec/decoder/vdec/vdec_h264_req_if.c         |  24 +-
 .../vcodec/decoder/vdec/vdec_h264_req_multi_if.c   |  76 ++--
 .../vcodec/decoder/vdec/vdec_hevc_req_multi_if.c   |  23 +-
 .../mediatek/vcodec/decoder/vdec/vdec_vp8_req_if.c |   2 +-
 .../vcodec/decoder/vdec/vdec_vp9_req_lat_if.c      |  46 ++-
 .../mediatek/vcodec/decoder/vdec_msg_queue.c       |   5 +-
 .../platform/mediatek/vcodec/decoder/vdec_vpu_if.c |  89 ++++-
 .../platform/mediatek/vcodec/decoder/vdec_vpu_if.h |   5 +
 drivers/media/platform/mediatek/vpu/mtk_vpu.c      |  19 +-
 include/media/media-request.h                      |   2 +
 29 files changed, 1017 insertions(+), 394 deletions(-)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
prerequisite-patch-id: 39595072439e69b2d244a670da45507ce8ed1cf0
prerequisite-patch-id: fdcd031b01e7814a6397f24ed5fab98c65465c2e
prerequisite-patch-id: dee8633604fd7528e9ebcb9de25a3e42231f1f80
prerequisite-patch-id: f464ff9a2860b4fc07c051961e26c10047a1731d
prerequisite-patch-id: 80c1a36957f211e414604f8cb14663279bd9da13
prerequisite-patch-id: a4abfe16fb9cfd55e44707491259f72f50783a33
prerequisite-patch-id: 472784c2603c63038b064dd36d867b9105a23eda
prerequisite-patch-id: b9bb46522b73329d7f2d92a42fc028bc520c50f3
prerequisite-patch-id: 3e9f9d5336485e4bd3be2a8726d2c2428619e286
prerequisite-patch-id: a3018f0ed76fe3308db195cb6c3992eb0912a9c2
prerequisite-patch-id: 051092a8424afa3002442799fb016651eb80f79f
prerequisite-patch-id: 0053f4a078d3c5436fac542ed7d1098575ccf475
prerequisite-patch-id: c263a79890cb2c7cc4160b723c55de905361db36
prerequisite-patch-id: d8a3b0e7f634d02d3ef0625a9ad0d7f2fcc20b31
prerequisite-patch-id: 2129e8aec7acd498dd7badbaa5610d03df7dc52d
prerequisite-patch-id: 6659ecd9b8bb8c38e13edadee8fa0003362ad45c
prerequisite-patch-id: 7d41207a5d2d040ef77700c1d8a8bfca933ce040
prerequisite-patch-id: 1e5eb8ffad8ac92cea848342d2dec1b73683e75a
prerequisite-patch-id: 4489e714c6a152266194fdef803ba5fb48a685c6
prerequisite-patch-id: 341fd7d3230b150b3e17f298d1c06cfb2ad3ad5a
prerequisite-patch-id: de717dc84d8be3c25942021a48b8c26ba714a432
prerequisite-patch-id: 263c52d86ef675aff8c1b6c348e9ecc3ac75d7cd
prerequisite-patch-id: 2b0b00b672f448f333e9def6b9864afc11df991a
prerequisite-patch-id: 9fbf014b290db330f44f6702777acdef8ed5d76f
prerequisite-patch-id: acac610274fe76d67cedcd2d9729659132ab891f
prerequisite-patch-id: afa01b367b18eebac4bded1729931f4b1d1fc2ae
prerequisite-patch-id: 2844bb2bbd9328add841f4b13bdbdd3c120ffa5f
prerequisite-patch-id: e7405e261fde65f2cbe4f9d78d15fd411fb749bb
prerequisite-patch-id: 0c447a1386c5e03b31bc0847425646109cd690c7
prerequisite-patch-id: cc7feed0c27dfea626f7b4f52a448ba44ee42671
prerequisite-patch-id: 63ae5551833d7cf13f82eb4e8c92ca2dc8d08da0
prerequisite-patch-id: b5a53bd79b1c508f0030bda3ce35f9f987e78f3b
prerequisite-patch-id: 7fdb1f5f7e1715b70ada5625f96166ded461446e
prerequisite-patch-id: 4a7dd91d4a0739a41a071b57c440b60d063195d5
prerequisite-patch-id: 5a545bd8b6808120991ca7cd9f3cbf26e1e881bd
prerequisite-patch-id: 01e211eaef1150048d8c15c418b7142281395ef8
prerequisite-patch-id: 7b9ec6a660633100a66b2db3f29ccf6f04bda933
prerequisite-patch-id: feee24616bbb6fe1d8a38cbb8db681085a85c2a6
