Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269737;
	b=odSDtupwpXn5dVeoUoIAgXXYAptpFHjrKOfvif9kjcVoVbTIi4Hum/rZqYaAGE45fh4D
	 +lI5w6r39KD8s2ego+LzIxAl+rN6uMbkYOawFAHx6YNRDeYbS0NhiDs2dIStnXpN2CDDV
	 nvDGaLm3YaLZOFTUiaHpN6sLf4k8qtQW1ZZ0eaA0gPkGxgYJuvrqQ2bP+75b5VSrR0WNC
	 ZXvgg2lh8IskccfpIaTkxUi32oFEyMZwTRj55kdyFWvSe6oXDW4reo76G/MigFGtnVS2B
	 ZrEKupuB+yG2wa78bTRGU1ZifRIFLwQsdceU3AUl/iF5cRHdH2zgL7NQ9QeOU4JSTUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2ZN9Lf40jo2q6D5phDjEwEHsULwVvD4k55FPPjaDpm8=;
	b=hXmsUbsgMbWAqeAzlvC8fYzRDLC2c41184iAvbz7LoYXbFrVZST5Qezt3D85wiKFTqGN
	 HUQ8K/5US6eh2P7haVtpvfrhKBF3iYB1z4SjSp1GcO3pYO13eUkkeqyr3sJWzTVfBRquI
	 r6ZZ/EfbKJzyzzoMH99xYwYAumY2w5ApSg38rBB+mh8j3BcJxK9jVQYd8n8+ivuP22och
	 FL3yQN8RPOMBlR2m5vcQp0sXu3sXAF7u1liuZkPxmW1P6gtFruXN2cUVEc83Mt5pRawqq
	 Pnzm2bM4AHQx8ADCEMYbmrx1zHQR4hVSvLaBkhytA27eiL2duQFXr980LpG+cCGPnxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZyvhKVP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB523606A33C;
	Thu,  3 Dec 2026 03:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZyvhKVP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775B41F00898;
	Thu,  3 Dec 2026 03:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269737;
	bh=2ZN9Lf40jo2q6D5phDjEwEHsULwVvD4k55FPPjaDpm8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GZyvhKVPvOoqRNcGYROCjTVrrZ3aVOwmF+93Ope59x22ypKn3xB3Eks+viATsHIW5
	 mWb76HtEGteZUS7cRQ+9Ew5Q0EZwUQdqL2NvVnmVNI4maJA7LCsj/nERMmtCu9dcZX
	 CCsEKXcEovCrPXBN7/DsU6N4QwC1aSexyDUqrvDAMvWMwKw7oTjje7UU2NWFBBeT/D
	 Y4FMXeooRp1JmiWoctYvq13yo1hKf2Cxnbp/duAK5zHSTkiyhhCGdVqMGfHscr1cEL
	 MJ85WIKhGAd73ybjUX+tm+/rf2w3YtJpkMn+v8JwXfWkoC1vIdY+G5mAtt43gdLv0o
	 51TUqjLxq77DA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dipa Ramesh Mantre <dipa.mantre@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	gaurav.kohli@oss.qualcomm.com,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: shikra: Enable CDSP & Modem cooling
Date: Wed,  2 Dec 2026 21:48:25 -0600
Message-ID: <179626972567.564856.2783115793576063593.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261119-b4-shikra_qmi_tmd-v2-1-87089ab2acbe@oss.qualcomm.com>
References: <20261119-b4-shikra_qmi_tmd-v2-1-87089ab2acbe@oss.qualcomm.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Thu, 19 Nov 2026 21:53:45 +0530, Dipa Ramesh Mantre wrote:
> Unlike the CPU, the CDSP/Modem does not throttle its speed automatically
> when it reaches high temperatures in shikra.
> 
> Set up CDSP/Modem cooling by throttling the CDSP and modem when they
> reach 115°C using the QMI TMD cooling device framework.
> 
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: shikra: Enable CDSP & Modem cooling
      commit: 859a995a75038d77f4a225adbfa28012719caa6f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
