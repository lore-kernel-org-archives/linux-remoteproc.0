Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474701;
	b=WD2RnFYbgv6b724J0XtG8Pl+zV65RBXeet4omklkVDE/4U5kDUI4nGjlOao7vP2VvOFo
	 2xLioIB0PgXDQojEv+UoB6Mo052iMZmPRL7cEGHmpAIg/lTZSdQ3a36cSJQgqKzlErmQK
	 1FnSfmdOQt3qQC8zmky8hA5rICYqTDT1+CWq0rGfWXwt3rMev+SurR7NlJAl2FcGN4ASA
	 fmJPin7amWJIeIpKepUWMj1ZCayJu6oSc5snqac4STtK7RvcTgIxUxbtR4dNhiEzncUo+
	 P2gFFOpzToJyjMRFQlrt6dOrDI4f9uyzOZ0//SV0oUn1fpwfgW9NCMB2CVzswCohMhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474701;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=g0OpU7qD+piAjhOodzDlJk0+b/R44zMmdSuklUlHrwU=;
	b=cDfKgoAXAW6hK+Bv1mjEP/mSg/SbrpA9q7+LdT+turNfnMz3pACHiaFBRrpROew4W5RM
	 nfGr87+qCaqRYwnROuX6R03gZi002Q9ecHvJST/h9FgRIlaeDylO+gkHCUG3Q+xDrs/mE
	 HtOlfXNVMk0zvuMh0618jAYD7by+8xD+hFJ+/2B1jrgIXAwzUsnWv1Mc3hfxLpwaSGX04
	 NkZcVOdr9cxLp3jIDx8rc+18tlv/naI65gNIWkEj+ohVTzbJYXiR/Up1DUdZj0abnq3Zv
	 uhCtmj5XDBw4qSTARDC7wmsFxWUyZyw3nj0anot87hLN0T3NmkfqKZD34wBP+sola3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hw2+1t1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A19606A685;
	Mon, 28 Dec 2026 16:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hw2+1t1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0AB91F000E8;
	Mon, 28 Dec 2026 16:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798474701;
	bh=g0OpU7qD+piAjhOodzDlJk0+b/R44zMmdSuklUlHrwU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hw2+1t1HHy6B2gopECMQ8Q9ubaf9kZKsi1kpPqUiIMN0bKmItctn2R93ZnlypeJip
	 SOFs+9Vcgf49+i4Voq2d+lwlfAz80ezK3O+ffJP2henFN1gWPa7pEYVqJxQDn24nzX
	 rAjVNhgzT1Znmj8noeSbvXZnFN61vux8vdyb/vX4nkWX878V6vnXm9AEA6rbLjaxla
	 Gc13YqmP3C5aUfwjbHkPMnLk2J0Qush5GSEcJcrH/nc5NrvvKowUCrLViXx7DWX4A8
	 mJ/Vcd2Moly57Vw7n9PWGPzPZisa+d4ipwkTYxur2hnQ1agpOeO8RqZdOFr9n9uMNs
	 m4yytZl7P92kQ==
Date: Mon, 28 Dec 2026 10:18:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	linux-remoteproc@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Mike Turquette <mturquette@linaro.org>, devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-arm-msm@vger.kernel.org, Xilin Wu <sophon@radxa.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Subject: Re: [PATCH 2/5] dt-bindings: remoteproc: qcom,adsp: Describe the
 SDM845 SLPI IMU clock
Message-ID: <179847469782.607780.6900833493849735150.robh@kernel.org>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
 <20261227-sdm845-imu-clk-v1-2-13d6b5290782@oss.qualcomm.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227-sdm845-imu-clk-v1-2-13d6b5290782@oss.qualcomm.com>


On Sun, 27 Dec 2026 10:42:32 +0200, Dmitry Baryshkov wrote:
> The SLPI firmware on SDM845 drives the IMU attached to the sensor
> island and always programs it to run from its external CLKIN pin. The
> clock for that pin has to come from the application processor: the
> firmware cannot enable any GCC general purpose clock itself.
> 
> Allow an imu subnode under qcom,sdm845-slpi-pas, describing the clock
> fed to the IMU while the SLPI runs and the pin states used to route it
> out of the SoC.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/remoteproc/qcom,adsp.yaml  | 26 ++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

