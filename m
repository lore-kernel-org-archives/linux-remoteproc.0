Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760876;
	b=NkAXMPyLdy1QMzpTsObMzigXBSrWEhOD/SbjgkL3Djr8o1nzymPfvtRC4uG5O2UM7pey
	 NlMTbq35GUq3eZ2zm/TEx+bLtBzKBDAcFQHQ5OA8yaNSCnWUZEMPyXqpD9lR5DYR/TssW
	 QxFem7jcwwt4bdjC6M3x4+jQbVZL5OBolL4a+/VBtV44hLcZnXSim3oLRngqI/N1erGi5
	 +a+IlQ0X0Hk2Bv50EUPkG0sgeyHM6ZV8++UnnCUTkQTBZYOZ5TLe7/lNwdVpTn+XoMlXl
	 kaBxehh/uAlqCw3FaaxOZ9nLWuZHG9c2gVsQ+JlLv/T+5pCgFpY659ZaReuav5nJLxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760876;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=/3VY8f0BdpYyzOSi7UDhailWs3RJhgYvplN9yDBtBJw=;
	b=otCwcfscYWz41NY/mgVsy6+F5OUcc4lOtQJNj1jbu0O2RdiHHT8uSxxQxV6H4QBnm/HM
	 nxq3q7BiDlBGeeLvWy3+/AlO9J6jOEsIuukLmPw5NfESnbgdk11QPXRoecYzljfp9QSGR
	 rgxWmBlmYqlqy/cyGP+0jSszyFOc9RdBMr3PIRwAQnb6sb1W71FosWgi7tqCcpJz+v//x
	 D0o1ApQGbZPSQGAv+DT09UV1p/eSMnapT98ypMi/3McLjRNrHD9AmcKU2cWquv3xmBwUm
	 CN4MAUmW57Gc9Wg8lvLZU69cv3CakuSJVBIrBN4UaCXurv0cE3jFB9BTc43qVlY+uUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gkdoN5AT;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4B160A263F;
	Sun, 20 Dec 2026 10:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4B160A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gkdoN5AT
X-UUID: 478aaec4fc5c11f1b9cf3d4034dccee2-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=/3VY8f0BdpYyzOSi7UDhailWs3RJhgYvplN9yDBtBJw=;
	b=gkdoN5ATL64LWcY15peDR7LXGLlUcrueGERlRA3EUbq3q1OMzxB/bzmqcwBPEKIftBpmLfjIJvZywOvPPDLDFOGKqx3sjw9OxnTeZv6bUEu/IqYgtGGsll0d+f/THW2kMRvu4fikacoOiAxP9Pn8RlDiK7aVsECXNKLbAjPJ1eI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:1ae073cb-c473-4a47-91ea-9d9206efe490,IP:0,U
	RL:0,TC:0,Content:-25,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-50
X-CID-META: VersionHash:d36851b,CLOUDID:42df9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:2|44|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_EDM_RNO
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 478aaec4fc5c11f1b9cf3d4034dccee2-20261220
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1900312418; Sun, 20 Dec 2026 18:01:09 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:05 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:03 +0800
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
Subject: [PATCH 19/34] media: mediatek: vcodec: validate decoder IPI acknowledgements
Date: Sun, 20 Dec 2026 18:00:13 +0800
Message-ID: <20261220100028.2627682-20-kyrie.wu@mediatek.com>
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

Reject decoder IPI messages for unknown instances before dereferencing or
modifying their context. Report invalid ACK IDs as failures and validate
the VSI mapping before using it.

Check each ACK's consumed fields against its received length. Keep
accepting the legacy VPU INIT ACK without firmware-version fields, while
requiring version and instance-ID fields for the newer ABI. These checks
prevent malformed acknowledgements from being accepted as successful
initialization.

Initialize the command result to -EINVAL before sending. The transport
can acknowledge a channel even when the codec callback discards its reply;
only an accepted codec ACK can report a successful command result.

Serialize result initialization, transport send and result readback with
a per-instance IPI mutex. LAT and CORE share the failure and signaled
fields; transport serialization alone leaves a window in which another
sender can overwrite an accepted ACK result with -EINVAL. Initialize
the mutex before INIT and release it on every transport-error path.
The receive callback completes ACKs without taking this mutex.

The corresponding sapphire backport was validated with decoder playback
and AV1 concurrent-instance CTS. The synchronization correction and this
explanation were prepared with AI assistance using a host reproducer and
device regression logs.

Fixes: 590577a4e525 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video Decoder Driver")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/decoder/vdec_vpu_if.c     | 55 ++++++++++++++++---
 .../mediatek/vcodec/decoder/vdec_vpu_if.h     |  5 ++
 2 files changed, 52 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
index 50f1e1613b6b..e11aa0f8018b 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
@@ -19,7 +19,8 @@ static u32 vpu_dec_get_vsi_addr(struct vdec_vpu_inst *vpu, const struct vdec_vpu
 		return msg->vpu_inst_addr;
 }
 
-static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
+static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg,
+				unsigned int len)
 {
 	struct vdec_vpu_inst *vpu = (struct vdec_vpu_inst *)
 					(unsigned long)msg->ap_inst_addr;
@@ -30,6 +31,10 @@ static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
 	/* the content in vsi is initialized to 0 in VPU */
 	vpu->vsi = mtk_vcodec_fw_map_dm_addr(vpu->ctx->dev->fw_handler,
 					     vpu_dec_get_vsi_addr(vpu, msg));
+	if (IS_ERR_OR_NULL(vpu->vsi)) {
+		vpu->failure = -EINVAL;
+		return;
+	}
 	vpu->inst_addr = msg->vpu_inst_addr;
 
 	mtk_vdec_debug(vpu->ctx, "- vpu_inst_addr = 0x%x", vpu->inst_addr);
@@ -46,6 +51,11 @@ static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
 	if (mtk_vcodec_fw_get_type(vpu->ctx->dev->fw_handler) == VPU)
 		return;
 
+	if (len < offsetof(struct vdec_vpu_ipi_init_ack, inst_id)) {
+		vpu->failure = -EINVAL;
+		return;
+	}
+
 	/* Check firmware version. */
 	vpu->fw_abi_version = msg->vdec_abi_version;
 	mtk_vdec_debug(vpu->ctx, "firmware version 0x%x\n", vpu->fw_abi_version);
@@ -53,6 +63,11 @@ static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
 	case 1:
 		break;
 	case 2:
+		if (len < offsetof(struct vdec_vpu_ipi_init_ack, inst_id) +
+		    sizeof(msg->inst_id)) {
+			vpu->failure = -EINVAL;
+			return;
+		}
 		vpu->inst_id = msg->inst_id;
 		break;
 	default:
@@ -116,16 +131,25 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 	const struct vdec_vpu_ipi_ack *msg = data;
 	struct vdec_vpu_inst *vpu;
 
+	if (!data || !priv || len < sizeof(*msg))
+		return;
+
 	dec_dev = (struct mtk_vcodec_dec_dev *)priv;
 	vpu = (struct vdec_vpu_inst *)(unsigned long)msg->ap_inst_addr;
 	if (!priv || !vpu) {
-		pr_err(MTK_DBG_V4L2_STR "ap_inst_addr is NULL, did the SCP hang or crash?");
+		pr_err(MTK_DBG_V4L2_STR "ap_inst_addr is NULL, did the SCP hang or crash?\n");
 		return;
 	}
 
-	if (!vpu_dec_check_ap_inst(dec_dev, vpu) || msg->msg_id < VPU_IPIMSG_DEC_INIT_ACK ||
+	if (!vpu_dec_check_ap_inst(dec_dev, vpu)) {
+		pr_err(MTK_DBG_V4L2_STR "invalid decoder instance for message id 0x%x\n",
+		       msg->msg_id);
+		return;
+	}
+
+	if (msg->msg_id < VPU_IPIMSG_DEC_INIT_ACK ||
 	    msg->msg_id > VPU_IPIMSG_DEC_GET_PARAM_ACK) {
-		mtk_v4l2_vdec_err(vpu->ctx, "vdec msg id not correctly => 0x%x", msg->msg_id);
+		mtk_vdec_err(vpu->ctx, "invalid msg=%X", msg->msg_id);
 		vpu->failure = -EINVAL;
 		goto error;
 	}
@@ -136,7 +160,11 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 
 	switch (msg->msg_id) {
 	case VPU_IPIMSG_DEC_INIT_ACK:
-		handle_init_ack_msg(data);
+		if (len < offsetof(struct vdec_vpu_ipi_init_ack, vdec_abi_version)) {
+			vpu->failure = -EINVAL;
+			break;
+		}
+		handle_init_ack_msg(data, len);
 		break;
 
 	case VPU_IPIMSG_DEC_START_ACK:
@@ -148,10 +176,15 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 		break;
 
 	case VPU_IPIMSG_DEC_GET_PARAM_ACK:
+		if (len < offsetof(struct vdec_vpu_ipi_get_param_ack, reserved)) {
+			vpu->failure = -EINVAL;
+			break;
+		}
 		handle_get_param_msg_ack(data);
 		break;
 	default:
 		mtk_vdec_err(vpu->ctx, "invalid msg=%X", msg->msg_id);
+		vpu->failure = -EINVAL;
 		break;
 	}
 
@@ -166,7 +199,9 @@ static int vcodec_vpu_send_msg(struct vdec_vpu_inst *vpu, void *msg, int len)
 	msgid = *(uint32_t *)msg;
 	mtk_vdec_debug(vpu->ctx, "id=%X", msgid);
 
-	vpu->failure = 0;
+	mutex_lock(&vpu->ipi_mutex);
+	/* A discarded reply must not make a successful send look acknowledged. */
+	vpu->failure = -EINVAL;
 	vpu->signaled = 0;
 
 	if (vpu->ctx->dev->vdec_pdata->hw_arch == MTK_VDEC_LAT_SINGLE_CORE) {
@@ -184,10 +219,13 @@ static int vcodec_vpu_send_msg(struct vdec_vpu_inst *vpu, void *msg, int len)
 	if (err) {
 		mtk_vdec_err(vpu->ctx, "send fail vpu_id=%d msg_id=%X status=%d",
 			     id, msgid, err);
-		return err;
+		goto unlock;
 	}
 
-	return vpu->failure;
+	err = vpu->failure;
+unlock:
+	mutex_unlock(&vpu->ipi_mutex);
+	return err;
 }
 
 static int vcodec_send_ap_ipi(struct vdec_vpu_inst *vpu, unsigned int msg_id)
@@ -215,6 +253,7 @@ int vpu_dec_init(struct vdec_vpu_inst *vpu)
 	size_t msg_size = offsetof(struct vdec_ap_ipi_init, shared_iova);
 	int err;
 
+	mutex_init(&vpu->ipi_mutex);
 	init_waitqueue_head(&vpu->wq);
 	vpu->handler = vpu_dec_ipi_handler;
 	vpu->ctx->vpu_inst = vpu;
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.h b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.h
index 57ed9b1f5eaa..ef64bb5f677a 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.h
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.h
@@ -7,6 +7,8 @@
 #ifndef _VDEC_VPU_IF_H_
 #define _VDEC_VPU_IF_H_
 
+#include <linux/mutex.h>
+
 struct mtk_vcodec_dec_ctx;
 
 /**
@@ -21,6 +23,7 @@ struct mtk_vcodec_dec_ctx;
  * @inst_id	: if fw_abi_version >= 2, contains the instance ID to be given
  *                in place of inst_addr in messages.
  * @signaled    : 1 - Host has received ack message from VPU, 0 - not received
+ * @ipi_mutex   : serializes command status initialization, send and readback
  * @ctx         : context for v4l2 layer integration
  * @wq          : wait queue to wait VPU message ack
  * @handler     : ipi handler for each decoder
@@ -37,6 +40,8 @@ struct vdec_vpu_inst {
 	uint32_t fw_abi_version;
 	uint32_t inst_id;
 	unsigned int signaled;
+	/* Serializes senders sharing failure and signaled. */
+	struct mutex ipi_mutex;
 	struct mtk_vcodec_dec_ctx *ctx;
 	wait_queue_head_t wq;
 	mtk_vcodec_ipi_handler handler;
