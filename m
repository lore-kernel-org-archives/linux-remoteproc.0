Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365837;
	b=3bcJXCGy9b+JRw0f0PsICYSAK52jVoaAoI4ULX0wLcEdPXdCm+myasMh2sUYPSAav1Ig
	 5CnG7vwF3JkWu9iSJPeof8YKnpubl70950X0G1Mc0Yid/2ejJVvzHsoLAptCwx+QJ68eS
	 TMwmRiEESwy5HPTuNV51vgoVMl8xbWWQl5bSTnt9RPmPFTqspz/dZawRRFFRBJAS9ouzv
	 bf61hWu19ElJNAbYJKE/TRPXCMkPfeadN6YdCDsyCB5gJXr0x0wNpJ8NSbNSwEUgnbjIE
	 v6hAIqJrLqwAn+essbH21P/pjyY1OQUZtoKJW3PuTcXazP7DuHRZAVb1w3w3hR8nh+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365837;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=tUfTpx21fHcJSUk7g83c0wpOaaTaFlbSgbNzPos5eAM=;
	b=Ja6bSqbva1bfOu6NjE1m/0Et92CwoplB2zFXgv4l+zqaTONZ5hGRMKD7Fa64s9o/WQYA
	 9jA+TodjJ+HyS0+RGUpVMtlsRBVyptOJ//nvi8eoejzdyyNEacrGT70K+vtUnx2UEZUuv
	 h1y4ccdvhkItqWZFAvGrMQj2EoEKbVY7rBBUuK0fasu2CA9njg06FeFShUq0ahDbKp63/
	 YKsqegKkudDszGCgKCQTzqX9IngjJ/eFuAV1Fsbp1YrYK+bDE+BShYoV9dXV1ACNPnAIO
	 zE5dOSgRdzN1ElELf+JEraMiYqOLgSgXM0S2FxO2lD6dslDTUxqo2MzfY2czMIVyXcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=LeLjUP1o;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6EC12606A32F;
	Fri,  4 Dec 2026 06:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=LeLjUP1o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:In-Reply-To:
	References:Subject:Date:Message-ID:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=tUfTpx21fHcJSUk7g83c0
	wpOaaTaFlbSgbNzPos5eAM=; b=LeLjUP1of+INGSN999sS0sv7ReVaYbwQg8Pwh
	XuY4KTNXziV02zTlJAplkXUCcGOc61yzwq5eIV6t962LRt5pSZELgYzXL/vO/XzT
	wtSRKc76Vx/iIGLrhIdAtEaQawo47Rim/feFFJ/cmQ6uHLv1qmJMYvfANngue9O2
	GX3sG8=
Received: from [127.0.1.1] (unknown [114.214.180.187])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgD3ZSoAXhJr6K8nAQ--.1721S2;
	Fri, 04 Dec 2026 14:30:24 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261027132944.242550-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261027132944.242550-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261127064025.1948456-1-gopikrishna.garmidi@oss.qualcomm.com>
Subject: Re: [PATCH] remoteproc: qcom_q6v5_pas: release the DTB firmware after
 loading it
Date: Fri, 04 Dec 2026 14:30:24 +0800
Message-ID: <179636582424.1319810.274845245692270149@mail.ustc.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgD3ZSoAXhJr6K8nAQ--.1721S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYV7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j
	6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26r
	xl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv
	0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z2
	80aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVAF
	wVW8AwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1r
	MI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJV
	WUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j
	6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYx
	BIdaVFxhVjvjDU0xZFpf9x07j7J5rUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREKB2sQqiJ67AA3sP

Please drop this patch.

Gopikrishna Garmidi posted the same change on 2026-11-27
(<20261127064025.1948456-1-gopikrishna.garmidi@oss.qualcomm.com>):
qcom_pas_load() releases the DTB firmware once it is copied into the
carveout. Mine only differs by dropping the pas->dtb_firmware member
instead of leaving it NULL, which is not worth a second series on the
same hunk.

I will review his version instead.

Regards,
Qianhui
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

