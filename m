Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760886;
	b=d7AaYK7OHZBhaZ91XIqgmDO+5t9uFbf/HkuAzy7fmqdAZDpsvtJGpQOevCD4rl6+unIF
	 zXinujsCiHMkXfPz8vc1aVkZNge2t8JPyLpOQBWoFLDrRb5FhtvZADYVgKvditP3AB9ac
	 T0kw3VUZEiBHxowngW5e8/Zh7yJXxez4VqRY47fPl7vrVnTdsRsyNgChS5bKPNSmogr23
	 +0Z7DjSljcyxQD5BNFluU2mI60/92PJCBHMZT6qTpyWMqHopFA9tAWXNVCjSIU2V85p2L
	 lhVlkdimZZK7pRHQnnfE0NCiWCRoXDuMGb0R0Cq9e/VBPiAvu/zzscuvZ9+toubOn7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760886;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=CyQnUliCngHaquq4a6HTi4Jz4RllQbNZRxz+LXRWizI=;
	b=dbtp4jjlMRG0RECmKgh5vg5fJozqNRCn3cMpJofGY5AZvYTAL4l+kM7Eh2tgA68YmLJI
	 GY2IsLhsTouOrJDlQLgsXS/0qyALnd0M+UKWSFA2CS1d/BIbJuGIJwt8/7y9iTNgNe7e0
	 3uaaERxX+fLpAri8LNUEDVdZ9TawIPbecUzo+OQ3FHSfVEqExCPuv4rPTmB8EphiJeUk+
	 wBD7Gdp7hXw1Drl0V0U1JvCsaKBEDbu+e0GgU6pQkGqLgqrRIzrJrDdf71dLFmYJaT4dy
	 f7LiMRI8mBaWhX0pRRt8M4LsGFe/Je5NMoDWOccVw9o8+Pq/jDfPHzWBs3O0x2vmHUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=fail reason="signature verification failed" header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XgI6Nwme;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5993660A2627;
	Sun, 20 Dec 2026 10:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5993660A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XgI6Nwme
X-UUID: 4f4f89aefc5c11f1b9cf3d4034dccee2-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=0rbAuWU8lVmyByHf+e8JsBATQthXCxdfAe07hk5cQzw=;
	b=XgI6NwmeaMg6WwM79DZmStZbAbc0w1Phb8qZoiL8gLvvWiILYmWde5I+CTW9+wjX1YHv+APz1T18iivJVPaN1wMEhsraFWPtL7lB7tijXv8cAGXBGFEcj10AtQKKjon/jScYR6pWZ49MIioDLRiBgbIIGuM9jqj/PY1iAvxhj5A=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:2d385ba5-a1a9-4e7e-9c3b-191a46afe959,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:ab172b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4f4f89aefc5c11f1b9cf3d4034dccee2-20261220
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1218597802; Sun, 20 Dec 2026 18:01:22 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:20 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:19 +0800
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
Subject: [PATCH 28/34] media: mediatek: vcodec: bound debugfs output lengths
Date: Sun, 20 Dec 2026 18:00:22 +0800
Message-ID: <20261220100028.2627682-29-kyrie.wu@mediatek.com>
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

Use scnprintf for debugfs output so the accumulated offset counts bytes
actually stored. snprintf returns the untruncated length, which can advance
the offset past the allocation and make subsequent writes and the userspace
copy exceed the buffer.

Keep the offset and copied length inside the allocation even when format
strings or instance information exhaust the output space.

Fixes: 07b7e505ff13 ("media: mediatek: vcodec: Get each context resolution information")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/common/mtk_vcodec_dbgfs.c | 76 +++++++++----------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
index 30ee9815d06f..77f1f5eecf86 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
@@ -18,53 +18,53 @@ static void mtk_vdec_dbgfs_get_format_type(struct mtk_vcodec_dec_ctx *ctx, char
 
 	switch (ctx->current_codec) {
 	case V4L2_PIX_FMT_H264_SLICE:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\toutput format: h264 slice\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\toutput format: h264 slice\n");
 		break;
 	case V4L2_PIX_FMT_VP8_FRAME:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\toutput format: vp8 slice\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\toutput format: vp8 slice\n");
 		break;
 	case V4L2_PIX_FMT_VP9_FRAME:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\toutput format: vp9 slice\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\toutput format: vp9 slice\n");
 		break;
 	case V4L2_PIX_FMT_HEVC_SLICE:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\toutput format: hevc slice\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\toutput format: hevc slice\n");
 		break;
 	case V4L2_PIX_FMT_AV1_FRAME:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\toutput format: av1 slice\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\toutput format: av1 slice\n");
 		break;
 	default:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tunsupported output format: 0x%x\n",
-				    ctx->current_codec);
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tunsupported output format: 0x%x\n",
+				     ctx->current_codec);
 	}
 	*used += curr_len;
 
 	switch (ctx->capture_fourcc) {
 	case V4L2_PIX_FMT_MM21:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tcapture format: MM21\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tcapture format: MM21\n");
 		break;
 	case V4L2_PIX_FMT_MT21C:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tcapture format: MT21C\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tcapture format: MT21C\n");
 		break;
 	case V4L2_PIX_FMT_MT2110T:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tcapture format: MT2110T (10bit tile mode)\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tcapture format: MT2110T (10bit tile mode)\n");
 		break;
 	case V4L2_PIX_FMT_MT2110R:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tcapture format: MT2110R (10bit raster mode)\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tcapture format: MT2110R (10bit raster mode)\n");
 		break;
 	default:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tunsupported capture format: 0x%x\n",
-				    ctx->capture_fourcc);
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tunsupported capture format: 0x%x\n",
+				     ctx->capture_fourcc);
 	}
 	*used += curr_len;
 }
@@ -73,21 +73,21 @@ static void mtk_vdec_dbgfs_get_help(char *buf, int *used, int total)
 {
 	int curr_len;
 
-	curr_len = snprintf(buf + *used, total - *used,
-			    "help: (1: echo -'info' > vdec 2: cat vdec)\n");
+	curr_len = scnprintf(buf + *used, total - *used,
+			     "help: (1: echo -'info' > vdec 2: cat vdec)\n");
 	*used += curr_len;
 
-	curr_len = snprintf(buf + *used, total - *used,
-			    "\t-picinfo: get resolution\n");
+	curr_len = scnprintf(buf + *used, total - *used,
+			     "\t-picinfo: get resolution\n");
 	*used += curr_len;
 
-	curr_len = snprintf(buf + *used, total - *used,
-			    "\t-format: get output & capture queue format\n");
+	curr_len = scnprintf(buf + *used, total - *used,
+			     "\t-format: get output & capture queue format\n");
 	*used += curr_len;
 }
 
 static ssize_t mtk_vdec_dbgfs_write(struct file *filp, const char __user *ubuf,
-				    size_t count, loff_t *ppos)
+				     size_t count, loff_t *ppos)
 {
 	struct mtk_vcodec_dec_dev *vcodec_dev = filp->private_data;
 	struct mtk_vcodec_dbgfs *dbgfs = &vcodec_dev->dbgfs;
@@ -132,16 +132,16 @@ static ssize_t mtk_vdec_dbgfs_read(struct file *filp, char __user *ubuf,
 	list_for_each_entry(dbgfs_inst, &dbgfs->dbgfs_head, node) {
 		ctx = dbgfs_inst->vcodec_ctx;
 
-		curr_len = snprintf(buf + used_len, total_len - used_len,
-				    "inst[%d]:\n ", ctx->id);
+		curr_len = scnprintf(buf + used_len, total_len - used_len,
+				     "inst[%d]:\n ", ctx->id);
 		used_len += curr_len;
 
 		if (dbgfs_index[MTK_VDEC_DBGFS_PICINFO]) {
-			curr_len = snprintf(buf + used_len, total_len - used_len,
-					    "\treal(%dx%d)=>align(%dx%d) 10bit(%d)\n",
-					    ctx->picinfo.pic_w, ctx->picinfo.pic_h,
-					    ctx->picinfo.buf_w, ctx->picinfo.buf_h,
-					    ctx->is_10bit_bitstream);
+			curr_len = scnprintf(buf + used_len, total_len - used_len,
+					     "\treal(%dx%d)=>align(%dx%d) 10bit(%d)\n",
+					     ctx->picinfo.pic_w, ctx->picinfo.pic_h,
+					     ctx->picinfo.buf_w, ctx->picinfo.buf_h,
+					     ctx->is_10bit_bitstream);
 			used_len += curr_len;
 		}
 
