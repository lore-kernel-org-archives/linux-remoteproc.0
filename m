Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760858;
	b=ac9fYr2vxQj+caJG+Xwk4CEVnQyFJiwAhrv5oO0TimRViLTO12XBsSl3cLk4BebSFeQn
	 02Pet//T2manlqqd+fFXr8Vfpr/I/klpXHdYYd2p6QZAEKGj6XcUiJYgtJt+U09AaacgK
	 ee109XoHk2GsNjWX818H4gIzi8lUsslF0dqNWxib/sj5uRMHv1W5/+i4wp1zmJDXx+m9V
	 6wmGdiFvkqm4rS5qE7zOJpHtzKbld+6IibReY02Yf5ikQoCr82/qFTFI0xmYNsUp1kAYt
	 Z2UU7h1vgPRi4SwhvnBqh1ob+nPjqiAgskIGys1l4JDbcClvi33gAWBsPzz7m62eL0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760858;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=/EhM+bzatyBm9lrWHWouunW6LBB17Tj55WxnORWNYkQ=;
	b=YZLX/mcOr/yVOcx7XBj7gjd4qGe5M8vRkBffWzpKFdGcUtsdl2LLyyY8c3G/iX0IgAYi
	 YcwCamWCXs/Jpt8CbDMAJY6JufDXdc9Ze4yJcTQarreiFrs6Mf17gu4U0hI4HJqXMq0bG
	 Zf0jBDCszL1YlhNFO+Wj7oN2cUPTyxL7MFlzRdO4+NBhRZeIefXBm5PWPjD5aq0jO551U
	 8xAQBtO+XU8axjlsEpKnKigLDDCcOEds/1RmsI39GBCiCaAiKDGQB57RvZerT/73HMvyg
	 H6DMRKcyqZ/cJGxLUtjCxjEozYzjhc/v7cO1h7eNbEjM3x4fpQHXA9GWhZU9tMp3chg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=NX77fozv;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D57E60A261F;
	Sun, 20 Dec 2026 10:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D57E60A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=NX77fozv
X-UUID: 3c8cd6b4fc5c11f1b9cf3d4034dccee2-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=/EhM+bzatyBm9lrWHWouunW6LBB17Tj55WxnORWNYkQ=;
	b=NX77fozv/O2leAWr2OCZ6jGXSm4TibXqyfkoSPjoX4651byT9/vA1QSClGACkwWtlPzJJq00DlcQlBLjzmIyz/XTt7fSuP4I6ieqJvthU4AvMBJCilp9noLLh+ALBHUDw7R7wDfZf6tpneiDWb5Mi1+V9xq1rF7uaj3A7hEW+fo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:2569e866-b8ac-4821-8eb5-8d96462c4d93,IP:0,U
	RL:0,TC:0,Content:-25,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-50
X-CID-META: VersionHash:d36851b,CLOUDID:96de9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3c8cd6b4fc5c11f1b9cf3d4034dccee2-20261220
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2128452376; Sun, 20 Dec 2026 18:00:50 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:49 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:47 +0800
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
Subject: [PATCH 10/34] media: mediatek: vcodec: validate H264 SPS dimensions
Date: Sun, 20 Dec 2026 18:00:04 +0800
Message-ID: <20261220100028.2627682-11-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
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

H.264 SPS controls describe the coded width in macroblocks and height in
map units. The decoder copies these values into firmware parameters and
builds reference lists without checking that the coded dimensions fit the
configured CAPTURE geometry.

Add a shared SPS geometry check and use it in the legacy single-core,
multi-core single and LAT parameter paths before copying parameters or
updating the DPB and reference lists. Compare the minus-one control fields
against the CAPTURE dimensions divided by the macroblock size. Account
for the doubled map-unit height when FRAME_MBS_ONLY is clear.

Preserve valid SPS parameters, the existing field-picture policy and
CAPTURE buffer address and offset calculations.

Fixes: 06fa5f757dc5 ("media: mtk-vcodec: vdec: support stateless H.264 decoding")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/decoder/vdec/vdec_h264_req_common.h         | 10 ++++++++++
 .../mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c    |  2 ++
 .../vcodec/decoder/vdec/vdec_h264_req_multi_if.c       |  4 ++++
 3 files changed, 16 insertions(+)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
index 31ffa13160a3..a6d3adc3f958 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
@@ -27,6 +27,16 @@
 
 #define H264_MAX_MV_NUM				32
 
+static inline bool mtk_vdec_h264_is_valid_sps(const struct mtk_vcodec_dec_ctx *ctx,
+					      const struct v4l2_ctrl_h264_sps *sps)
+{
+	unsigned int mb_height = sps->flags & V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY ?
+				 MB_UNIT_LEN : 2 * MB_UNIT_LEN;
+
+	return sps->pic_width_in_mbs_minus1 < ctx->picinfo.buf_w / MB_UNIT_LEN &&
+	       sps->pic_height_in_map_units_minus1 < ctx->picinfo.buf_h / mb_height;
+}
+
 /**
  * struct mtk_h264_dpb_info  - h264 dpb information
  *
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
index 1f691cd2f4c3..2cefe8d0916b 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
@@ -116,6 +116,8 @@ static int get_vdec_decode_parameters(struct vdec_h264_slice_inst *inst)
 	sps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_SPS);
 	if (IS_ERR(sps))
 		return PTR_ERR(sps);
+	if (!mtk_vdec_h264_is_valid_sps(inst->ctx, sps))
+		return -EINVAL;
 
 	pps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_PPS);
 	if (IS_ERR(pps))
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
index e50bb0f4c3bc..ea3678e8b19a 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
@@ -287,6 +287,8 @@ static int vdec_h264_slice_fill_decode_parameters(struct vdec_h264_slice_inst *i
 	sps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_SPS);
 	if (IS_ERR(sps))
 		return PTR_ERR(sps);
+	if (!mtk_vdec_h264_is_valid_sps(inst->ctx, sps))
+		return -EINVAL;
 
 	pps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_PPS);
 	if (IS_ERR(pps))
@@ -331,6 +333,8 @@ static int get_vdec_sig_decode_parameters(struct vdec_h264_slice_inst *inst)
 	sps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_SPS);
 	if (IS_ERR(sps))
 		return PTR_ERR(sps);
+	if (!mtk_vdec_h264_is_valid_sps(inst->ctx, sps))
+		return -EINVAL;
 
 	pps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_PPS);
 	if (IS_ERR(pps))
